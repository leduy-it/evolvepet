# Contributing to AgentPet

Thanks for your interest in improving AgentPet! Contributions of all sizes are welcome.

## Getting started

```bash
git clone https://github.com/ntd4996/agentpet.git
cd agentpet
swift build          # build
swift test           # run the test suite
./scripts/build-app.sh release   # produce AgentPet.app
open build/AgentPet.app
```

Requires macOS 13+ and a recent Swift toolchain (Swift 6 / Xcode 15+).

## Project layout

- `Sources/AgentPetCore/` — pure, testable core: session state, event model, hook
  parsing/installing, the Unix-socket server. No AppKit/SwiftUI here.
- `Sources/App/` — the macOS app: menu bar, floating pet, Settings, controllers.
- `Tests/AgentPetCoreTests/` — unit tests for the core.
- `scripts/` — app packaging and asset generation.

The split keeps logic (Core) independent of UI so it stays unit-testable.

## Guidelines

- Keep changes focused; match the surrounding style.
- Add or update tests in `AgentPetCore` for any behavior change.
- Run `swift test` before opening a PR; CI must stay green.
- Conventional commit messages (`feat:`, `fix:`, `docs:`, `refactor:`...).

## Pets

Community pets use the open Codex pet-pack format and are added via Browse or
import. The macOS app also ships a curated set from
[hatch-pet-plus](https://github.com/leduy-it/hatch-pet-plus). To update these
bundled packs, copy their committed manifests and sprite sheets with:

```bash
python3 scripts/sync-bundled-pets.py ../hatch-pet-plus PET_ID [PET_ID ...] --revision COMMIT
```

Keep the upstream commit in the sync commit message. Use Browse or import for
other artwork.

## Reporting issues

Open an issue with steps to reproduce, your macOS version, and which agent
(Claude Code / Codex / Gemini CLI) you were running.
