---
name: pixel-art-fidelity
description: Use when generating, converting, reviewing, or integrating pixel art that must retain a distinctive authored style, character identity, and readable motion.
---

# Pixel-art fidelity

Pixelation is the final encoding of an image. It does not create a coherent pixel-art style from a generic render. Preserve the authored shapes, palette decisions, silhouette, and personality before reducing or exporting pixels.

## Define the visual contract first

Before generating or converting an asset, identify the reference art and record the visual decisions that must survive the process.

- silhouette and distinctive identity cues
- intended viewing angle and scale
- palette families and contrast hierarchy
- outline, cluster, and highlight language
- frame dimensions, frame order, and animation timing
- foot or contact anchor
- physical left and right
- transparent-background and export requirements

Use a fixed template for repeated characters or animation sets. Keep the same canvas, anchor, facing order, and reference treatment across generations.

## When a 3D source is involved

Model for the target view and silhouette. Use a deliberate camera and simplified forms that carry the reference character. Avoid smooth default materials, uncontrolled PBR highlights, and detail that disappears at the target scale.

Use 3D to solve depth, perspective, or pose consistency. Keep the final pixel language authored in the render and cleanup stage. Do not take an arbitrary frame, blur it, and apply a generic pixelation filter.

## Convert with control

Render at a known working resolution and use nearest-neighbor filtering where the project requires hard pixels. Keep the reduction factor and palette treatment explicit. Remove unwanted background pixels, crop only when the contract permits it, and align the contact anchor automatically where possible.

For a runtime target that uses integer scaling, prefer an integer-compatible working raster. A Full HD image can be a high-resolution reference or source. For a `576×324` runtime, a final working raster such as `1152×648` or `1728×972` keeps the reduction integer. A `1920×1080` source needs a deliberate, validated resampling step because its scale is not an integer multiple of `576×324`.

## Review at two scales

Inspect the asset at one-to-one pixels and inside the moving game. Check the following.

- The silhouette reads without relying on texture noise.
- Key identity cues survive every frame and facing.
- Feet, wheels, shadows, and other contact points stay anchored.
- Adjacent frames do not smear or invent inconsistent anatomy.
- Physical left and right remain correct. Do not mirror a protagonist at runtime when the design requires authored sides.
- The palette remains legible against the actual background.
- Transparency, cropping, and export settings do not introduce halos.
- The asset remains readable during movement, effects, and camera changes.

Reject a result that looks like generic smooth 3D, has noisy post-processing, loses its identity, or only works as a still image.

## Integrate through the project's pipeline

Put approved source data where the project expects it. Regenerate derived images with the project's generator scripts, keep generated sheets and viewers synchronized, and run the project's art checks. Register every runtime resource in the project's export configuration when the engine uses an allowlist.

## Related skill

Use `pixel-depth-art` when the task depends on camera, parallax, occlusion, or 2D and 3D composition rather than sprite fidelity alone.
