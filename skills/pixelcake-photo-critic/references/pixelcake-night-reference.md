# Pixelcake night-landscape reference

This reference comes from the user's night photograph of a bright church/building among red rock and stars. It is a calibration reference, not a universal preset.

## Established aesthetic target

- deep blue-black sky
- dark red rock
- amber/golden light
- warm-white architecture
- natural, restrained cinematic contrast
- a feeling of a solitary sacred building in wilderness
- enough black to preserve night atmosphere, but not featureless dead black everywhere
- visible rock texture without bright rocks stealing the subject
- no oily denoising, artificial star sharpening, or excessive teal-orange grading

## Stable reference values and directions

The final stable color-wheel direction recorded in the conversation was:

- shadows: H 220 / S 10 / L 0
- midtones: H 30 / S 0 / L 0
- highlights: H 38 / S 4 / L 0

Use these only when Pixelcake exposes the same controls and the current image has the same night color problem. Replace rather than stack old color-grade values.

For a similar image, the accepted final judgement was:

- do not keep raising the whole church or global exposure
- if only the left triangular wall is slightly closed, use a tiny local change such as about +0.03 to +0.05 exposure and +3 to +5 shadows, only if Pixelcake can apply it precisely
- otherwise leave the church alone
- preserve the central lit rock as a visual path, but do not lift every rock
- keep the warm halo if it looks like real light; reduce it only if it becomes a distracting brown/orange fog
- keep the horizontal composition and large sky space when they support the image

The previous conversation also recorded a stable rock/plant-mask state as a reference starting point for a closely matching version: exposure +0.15, shadows +20, blacks 0, contrast +3, texture +10, clarity +5, dehaze +2, temperature -6, saturation -12, and noise reduction +5. Do not paste this blindly into a new Pixelcake image; start lower if the current version is already contrasty or the software response differs.

## Explicitly rejected approaches

Treat these as historical failures, not recipes:

- applying Lightroom-like highlights -90 in Pixelcake; the user's church became visually absent
- a large church-light suppression mask such as exposure -0.80 and highlights -100 when the church is already controlled
- large rock lifts around exposure +0.40 and shadows +35, which made the rocks too bright
- combining blacks -20, contrast +15, and dehaze +8 with a heavy bottom gradient, which made the foreground dead black
- excessive manual or local denoising that turns rock texture into a painted surface
- adding radial or linear masks after the final tonal relationship is already working
- continuing to raise the whole church because it feels slightly less dramatic beside a very dark environment

## Reference-image comparison rule

When comparing with another photographer's version, first describe the luminance architecture:

- subject brightness
- surrounding-rock brightness
- sky black level
- local contrast around the light path
- highlight clipping and shadow loss

The reference image may have stronger impact because the church is brighter against a nearly black environment, while also losing more highlight or shadow detail. State both facts. Use the reference to understand separation, not to copy its slider values or assume that stronger contrast means higher artistic quality.
