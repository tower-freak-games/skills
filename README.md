# Tower Freak Games skills

Reusable Codex skills for Tower Freak Games projects. The skills describe production methods that can travel between games and engines. A game's own instructions remain authoritative for its renderer, asset paths, narrative, input, export, and tests.

## Included skills

- `ai-assisted-game-production` keeps multi-tool work bounded, documented, and reviewable.
- `pixel-art-fidelity` protects authored silhouettes, palette, identity, anchors, and motion.
- `pixel-depth-art` handles camera, occlusion, parallax, and 2D or 3D-assisted depth.
- `game-performance-budgeting` turns profiler evidence into small, reversible performance changes.

The `templates` directory contains a compact project state packet and an asset contract. The install script links these skills into the local Codex skill directory with a `tfg-` prefix.

## Install

```sh
TFG_SKILLS_HOME="$HOME/.agents/skills" ./scripts/install-global.sh
```

Set `TFG_SKILLS_HOME` to another skill directory when the host uses a different global location. Projects should pin or copy the skill revision they depend on when reproducibility matters.

## Project composition

A project can add local skills that apply these generic methods to its own design and runtime. Keep engine and game rules in that project. Do not move a game's viewport, narrative, or export invariants into a studio-wide skill.
