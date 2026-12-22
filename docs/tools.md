# Tools we use

Third-party tools are linked, not copied into this repository. Check each project's licence.
Install from the official source and keep binaries outside your game repository.

## AI agents
| Tool | Role |
| --- | --- |
| [Claude Code](https://github.com/anthropics/claude-code) | lead: plans, audits, commits |
| [Codex CLI](https://github.com/openai/codex) | primary worker |
| [OpenCode](https://github.com/sst/opencode) | fallback worker when the primary hits a limit |

## Godot and GDScript
| Tool | What we use it for |
| --- | --- |
| [Godot Engine](https://github.com/godotengine/godot) 4.7 | engine; headless test scenes |
| [gdtoolkit](https://github.com/Scony/godot-gdscript-toolkit) 4.5 | fast syntax check of changed files, style report |
| [GDScript Linter](https://github.com/graydwarf/godot-gdscript-linter) | complexity and long-function report |
| [gdUnit4](https://github.com/MikeSchulze/gdUnit4) 6.2.3 | unit test suite |

## Device, graphics and performance
| Tool | What we use it for |
| --- | --- |
| [Maestro](https://github.com/mobile-dev-inc/maestro) | smoke test on a real phone |
| [meshoptimizer / gltfpack](https://github.com/zeux/meshoptimizer) | dry-run report of model size savings |
| [RenderDoc](https://github.com/baldurk/renderdoc) | GPU frame inspection |
| [Android GPU Inspector](https://github.com/google/agi) | frame capture on Android |
| [Perfetto](https://github.com/google/perfetto) | system traces from the phone |

## Open-source games we studied (read only, nothing copied in)
- [godot-open-rts](https://github.com/lampe-games/godot-open-rts)
- [Godot-4-VectorFieldNavigation](https://github.com/D2klaas/Godot-4-VectorFieldNavigation)
- [godot-rust-crowd-manager](https://github.com/aleksandrovskoye/godot-rust-crowd-manager)
- [0 A.D.](https://github.com/0ad/0ad)
- [openage](https://github.com/SFTtech/openage)
