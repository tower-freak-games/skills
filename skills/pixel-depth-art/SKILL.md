---
name: pixel-depth-art
description: Use when building a 2D, 2.5D, or 3D-assisted pixel-art scene where camera, depth, occlusion, parallax, or contact shadows must survive into gameplay.
---

# Pixel depth art

Depth comes from a coherent scene relationship between camera, geometry, layers, lighting, shadows, and occlusion. A low-detail 3D model followed by a pixelation filter usually preserves the wrong relationship and produces a flat or generic result.

## Lock the scene language first

Choose the gameplay camera, projection, horizon, view scale, and layer order before detailing assets. Test the blockout from the actual gameplay camera, not only from a free editor view.

Decide which elements are true geometry, which are billboard or paper sprites, which are background layers, and which are screen-space effects. Keep those decisions stable across a scene family.

## Build depth deliberately

- Give ground contact a readable footprint and shadow.
- Keep foreground, playable, and distant layers separated by a clear depth rule.
- Use occluders and cutaways that preserve player readability.
- Use camera motion and parallax only when they clarify space.
- Shape foliage, roofs, walls, and props for the target camera instead of relying on generic round forms.
- Use roughness, texture filtering, and light direction that support the project's palette and pixel clusters.

Nearest filtering alone does not create depth. Check whether the scene still reads when textures are simplified and effects are reduced.

## Use high-resolution sources without losing final pixels

A Full HD render can be useful for reference, composition review, or a source pass. It should not silently become the game's final raster. Downsample through a deliberate, tested pipeline.

When the runtime uses a `576×324` pixel target, use an integer-compatible working raster such as `1152×648` or `1728×972` for final pixel conversion. A `1920×1080` source has a non-integer relationship to that target and needs validated resampling before it is accepted as runtime art.

## Validate the depth pass

Review the scene from the gameplay camera in motion. Check the following.

- Characters and props retain a believable relationship to the floor.
- Shadows remain attached to their source and do not turn into decoration.
- Roofs, trees, walls, and doorways reveal or hide the player consistently.
- The player remains readable against foreground and background values.
- Parallax does not create a second, conflicting camera.
- Lighting does not wash out the palette or introduce glossy generic surfaces.
- A sprite or billboard does not become a flat card when the camera moves.
- The scene remains performant in the target renderer and exported build.

If a depth cue is necessary for gameplay, test it with temporary flat colors before polishing it.

## Integration boundaries

A Three.js or Blender preview can be a source and review stage. The game's engine and export pipeline remain authoritative. Keep camera and render assumptions written down, preserve the project's asset naming and anchors, and regenerate derived assets through the project's approved scripts.

Use `pixel-art-fidelity` for the final sprite language and `game-performance-budgeting` before adding expensive layers, particles, or dynamic geometry.
