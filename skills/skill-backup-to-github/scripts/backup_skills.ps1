[CmdletBinding()]
param(
    [string]$RepositoryPath = $env:CODEX_SKILLS_BACKUP_REPO,
    [string[]]$Exclude = @(),
    [switch]$Commit,
    [switch]$Push
)

$ErrorActionPreference = 'Stop'

if ($Push -and -not $Commit) {
    throw '-Push requires -Commit.'
}

$codexRoot = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$sourceRoot = Join-Path $codexRoot 'skills'
if (-not (Test-Path -LiteralPath $sourceRoot -PathType Container)) {
    throw "Codex skills directory not found: $sourceRoot"
}

if ([string]::IsNullOrWhiteSpace($RepositoryPath)) {
    throw 'Provide -RepositoryPath or set CODEX_SKILLS_BACKUP_REPO.'
}
$RepositoryPath = (Resolve-Path -LiteralPath $RepositoryPath -ErrorAction Stop).Path
$destinationRoot = Join-Path $RepositoryPath 'skills'
if (-not (Test-Path -LiteralPath (Join-Path $RepositoryPath '.git') -PathType Container)) {
    throw "Not a Git repository: $RepositoryPath"
}
New-Item -ItemType Directory -Path $destinationRoot -Force | Out-Null

$excludedNames = @('.system') + $Exclude
$skills = Get-ChildItem -LiteralPath $sourceRoot -Directory | Where-Object {
    $_.Name -notin $excludedNames
}
if (-not $skills) {
    Write-Host "No user-installed skills found in $sourceRoot"
    exit 0
}

foreach ($skill in $skills) {
    $destination = Join-Path $destinationRoot $skill.Name
    New-Item -ItemType Directory -Path $destination -Force | Out-Null
    Get-ChildItem -LiteralPath $skill.FullName -Force | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination $destination -Recurse -Force
    }
    Write-Host "Synced $($skill.Name)"
}

$readmePath = Join-Path $RepositoryPath 'README.md'
if (-not (Test-Path -LiteralPath $readmePath -PathType Leaf)) {
    throw "README.md not found in backup repository: $RepositoryPath"
}
$readme = Get-Content -LiteralPath $readmePath -Raw
$skillBullets = (Get-ChildItem -LiteralPath $destinationRoot -Directory | Sort-Object Name | ForEach-Object {
    "- ``$($_.Name)``"
}) -join "`r`n"
$readmeSection = "## Included skills`r`n`r`n$skillBullets`r`n`r`n"
$readmePattern = '(?ms)^## Included skills.*?(?=^## |\z)'
if (-not [regex]::IsMatch($readme, $readmePattern)) {
    throw 'README.md does not contain an "## Included skills" section.'
}
$updatedReadme = [regex]::Replace($readme, $readmePattern, $readmeSection)
Set-Content -LiteralPath $readmePath -Value $updatedReadme -Encoding UTF8
Write-Host 'Updated README.md skill list'

$git = Get-Command git -ErrorAction Stop
Write-Host "`nRepository status:"
& $git.Source -C $RepositoryPath status --short
Write-Host "`nDiff summary:"
& $git.Source -C $RepositoryPath diff --stat

if (-not $Commit) {
    Write-Host "`nDry run complete. Review the diff before using -Commit."
    exit 0
}

& $git.Source -C $RepositoryPath add -- 'skills' 'README.md'
& $git.Source -C $RepositoryPath commit -m 'Back up installed Codex skills'
if ($LASTEXITCODE -ne 0) {
    throw 'Git commit failed or there were no staged changes.'
}

if ($Push) {
    & $git.Source -C $RepositoryPath push
    if ($LASTEXITCODE -ne 0) {
        throw 'Git push failed.'
    }
    Write-Host 'Backup pushed successfully.'
} else {
    Write-Host 'Commit created locally. Push was not requested.'
}
