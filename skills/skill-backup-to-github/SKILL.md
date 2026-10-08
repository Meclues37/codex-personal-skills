---
name: skill-backup-to-github
description: Back up user-installed Codex skills to a Git repository and optionally commit and push the reviewed changes. Use when the user wants to protect installed skills against system loss or synchronize their personal skills backup.
---

# Skill Backup to GitHub

Use the bundled `scripts/backup_skills.ps1` helper for the repeatable file-sync work.

## Workflow

1. Identify the local Codex skills directory: use `$env:CODEX_HOME\skills` when `CODEX_HOME` is set; otherwise use `$HOME\.codex\skills`.
2. Identify the backup repository. Prefer the user-provided path or `$env:CODEX_SKILLS_BACKUP_REPO`; never guess a repository from an unrelated current working directory. For this user, the intended remote is `Meclues37/codex-personal-skills`.
3. Run the helper without `-Commit` or `-Push` first. It copies each top-level skill directory except `.system` into the repository's `skills` directory and regenerates the README's `Included skills` section from the synchronized folders.
4. Review the diff for private machine paths, credentials, tokens, or unrelated files. Skill files can contain environment-specific paths; secrets must never be copied or committed.
5. Ask for confirmation immediately before committing and pushing. Only after confirmation rerun with `-Commit -Push` and report the resulting commit and remote status.

## Important boundaries

- This skill is invoked manually; Codex skills do not receive an automatic event whenever another skill is installed.
- Do not include OpenAI-managed `.system` skills. Include other top-level installed skills unless the user explicitly gives an exclusion list.
- Every successful sync must update the repository README list as well as the skill folders.
- Do not delete repository files merely because a local skill was removed unless the user explicitly asks to mirror deletions.
- Do not commit secrets or machine-specific credentials. A dry run and diff review are required before any commit or push.
- If the repository is not already cloned, explain the one-time clone command and wait for the user to provide or approve its local path; do not create a new GitHub repository implicitly.

## Example

```powershell
.\scripts\backup_skills.ps1 -RepositoryPath 'D:\path\to\codex-personal-skills'
```

After reviewing the output and confirming, use:

```powershell
.\scripts\backup_skills.ps1 -RepositoryPath 'D:\path\to\codex-personal-skills' -Commit -Push
```
