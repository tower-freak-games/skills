---
name: ai-assisted-game-production
description: Use when AI tools are helping build a game across code, art, audio, 3D scenes, or content. Establish project context, keep tool roles explicit, make small verifiable changes, and preserve human review of the final game.
---

# AI-assisted game production

Use this skill when more than one AI or authoring tool contributes to a game. The goal is a repeatable production loop that protects the game's identity while making AI work easier to review.

## Establish context before editing

Read the project's own instructions, design documents, current implementation, and verification commands. Record the parts that affect the task in a compact project state packet.

The packet should name the current engine and runtime target, the target devices, the render size and scaling rules, the input paths, the source-of-truth files, the asset locations, the relevant tests, and the current task status. Keep it short enough to reread at the start of a new session.

When the project already has a design document, that document owns style and product decisions. This skill supplies the production method and does not replace those decisions.

## Keep roles and boundaries clear

- A coding agent edits implementation and project configuration after inspecting the existing systems.
- An image or audio tool produces a candidate source asset with its prompt, reference, model, and license recorded.
- A 3D tool can provide geometry, camera, or depth references. It does not define the final pixel language by itself.
- The game engine is the authority for runtime behavior, input, ordering, and performance.
- A human review decides whether the result belongs in the game.

Pass artifacts between tools with explicit contracts. Include dimensions, frame order, anchors, naming, color rules, intended camera, and acceptable variation where those details matter.

## Use a small change loop

1. State the visible or measurable outcome in one sentence.
2. Name the files, assets, and runtime systems that may change.
3. Capture a baseline in the game or profiler when the task concerns behavior, visuals, or performance.
4. Make one bounded change.
5. Verify the result in the actual game at the target camera and input path.
6. Run the narrowest relevant automated check.
7. Record the result and the next decision in the project state packet.

A useful coding-agent request asks the agent to read the state packet and relevant project documents, report its proposed files and acceptance checks, make one bounded change, and run the named verification command. It should not ask the agent to redesign unrelated systems.

## Review generated work in context

A source image or attractive screenshot is evidence of a candidate. It is not evidence that the asset works in motion, with the game's camera, with the game's palette, or in the exported build.

Review assets at their actual runtime scale and in motion. Check silhouette, identity, depth cues, contact with the ground, frame-to-frame continuity, occlusion, readability, and the way the result interacts with the rest of the scene.

For code, check state transitions, repeated entry and exit, save compatibility, input parity, reduced-motion behavior, and the target export. Preserve existing values unless the task explicitly changes them.

## Keep provenance and scope visible

Record external references and licenses before importing them. Keep generated source files separate from approved runtime assets when the project benefits from that distinction.

Do not add a new tool, dependency, render path, or broad refactor only because an AI tool suggested it. Add it when the measured result and project goals justify it.

## Related resources

- Use `templates/project-state.md` for a compact project handoff.
- Use `templates/asset-contract.md` before generating or importing a character, prop, environment, or effect.
- Pair this skill with `pixel-art-fidelity`, `pixel-depth-art`, or `game-performance-budgeting` when those concerns are part of the task.
