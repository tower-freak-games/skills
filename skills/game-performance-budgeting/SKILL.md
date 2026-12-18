---
name: game-performance-budgeting
description: Use when a game slows as scenes, NPCs, effects, physics bodies, or world size grow. Profile a representative busy moment first, classify the bottleneck, and add only measured fixes that preserve behavior and frame pacing.
---

# Game performance budgeting

Treat performance as a measured product requirement. A game that feels good on a small test scene can stutter when the world, crowd, effects, or save state grows. The first task is to find where the frame goes.

## Measure before changing

Record the target frame rate, frame-time budget, render size, target devices, renderer, and a representative busy moment. Use the engine profiler and counters before adding optimization code. Separate render, script, physics, loading, allocation, and GPU costs.

Compare ratios and frame pacing on the target class of hardware. A fast desktop result does not prove acceptable browser or mobile behavior. Keep a before snapshot so each change can be reversed or evaluated.

## Choose the smallest matching fix

Use the category that matches the measured cost.

### Draw less

- Let engine visibility culling handle off-screen drawing when it already does so.
- Use texture atlases and batching where texture changes dominate draw calls.
- Use tilemaps or equivalent batched terrain structures instead of one node per tile.
- Crop large transparent padding when overdraw is measurable.
- Bake static decoration only when the profiler shows thousands of static elements are a cost.

### Update less

- Stop off-screen animation and scripts when the engine provides a visibility mechanism.
- Stagger far-away simulation by a stable object id so work does not arrive as a spike.
- Leave resting physics bodies asleep. Do not rewrite their position or velocity every tick.
- Use dirty flags for cached values and UI totals that change occasionally.
- Use a spatial grid or equivalent query structure for large numbers of nearby-object checks.

### Load and allocate less

- Stream world chunks around the camera with a margin beyond the visible edge.
- Pool short-lived objects only when repeated creation and freeing are measurable. Reset every pooled field on reuse.
- Keep weather and similar effects local to the camera with enough margin to avoid visible pop-in.
- Catch up elapsed-time systems in one calculation when they do not interact while unloaded.

## Keep behavior stable

Do not add every technique from a checklist. Each change should name the measured cost it addresses and the behavior it must preserve. Keep fixes behind a setting when a rollback or comparison is useful.

Check that culling, streaming, and weather margins do not pop at the screen edge. Check that staggered updates do not create periodic spikes. Check that pooled objects lose old timers, velocities, targets, and effects. Do not use elapsed-time catch-up for systems whose off-screen interactions matter without adding an appropriate simulation.

## Verify the result

After each change, repeat the same busy moment and compare the targeted profiler value, worst-frame time, visible result, and input responsiveness. Turn the change off and confirm the previous behavior returns. Walk across streamed boundaries, stress the highest object count, and test the exported build on the target renderer.

For AI-assisted changes, ask the coding agent to inspect the profiler first, explain which fixes match the observed costs, and make a small measured change. Avoid hand-written loops that hide every off-screen node when the engine's own culling is cheaper.

## Source inspiration

The list of draw, update, and allocation techniques is informed by the measured Godot examples in [SpriteCook's game optimization guide](https://www.spritecook.ai/blog/game-optimization-culling-pooling-chunk-streaming). Treat its timings as ratios and examples. Re-measure in the current project and target hardware.
