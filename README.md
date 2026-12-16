> ### 🍴 This is a fork of [**ntd4996/agentpet**](https://github.com/ntd4996/agentpet)
>
> **All the credit for the app below belongs to [Nguyễn Thành Đạt (@ntd4996)](https://github.com/ntd4996).** He built the pet, the agent monitors, the XP/level system, the care mechanics and both the macOS and Windows clients. This fork keeps his MIT licence and copyright intact — please [star the original](https://github.com/ntd4996/agentpet) and [support him](https://ko-fi.com/ntd4996).
>
> This fork is now developed and maintained by [**@leduy-it**](https://github.com/leduy-it), who contributes the evolution system and the zero-config buddy experience described below.
>
> **What this fork adds — pets that actually evolve.**
> Upstream, a pet's *stage* is cosmetic: it styles a rank badge, but the artwork never changes. Here a pet can declare evolution `stages` in its `pet.json`, and the sprite it renders is chosen by the level it has reached — so it visibly transforms as you code.
>
> ```jsonc
> {
>   "id": "volt",
>   "spritesheetPath": "stage-1.webp",     // unchanged — pets without stages work exactly as before
>   "stages": [
>     { "minLevel": 0,  "name": "Volt",    "spritesheetPath": "stage-1.webp" },
>     { "minLevel": 10, "name": "Anodane", "spritesheetPath": "stage-2.webp" }
>   ],
>   "attributes": { "type": "electric", "hp": 42, "atk": 61, "def": 38, "spd": 74 }
> }
> ```
>
> The extension is **backwards compatible**: an existing pet has no `stages`, gets one implicit stage, and behaves identically. It is intended to go back upstream as a PR.
>
> Pets are generated with [**hatch-pet-plus**](https://github.com/leduy-it/hatch-pet-plus), which emits the same `pet.json` + 8×11 spritesheet format AgentPet already reads.

<div align="center">
  <img src="assets/banner.png" alt="AgentPet" width="100%" />
  <p>
    <a href="https://trendshift.io/repositories/46602?utm_source=trendshift-badge&amp;utm_medium=badge&amp;utm_campaign=badge-trendshift-46602" target="_blank" rel="noopener noreferrer"><img src="https://trendshift.io/api/badge/trendshift/repositories/46602/daily?language=Swift" alt="ntd4996%2Fagentpet | Trendshift" width="250" height="55"/></a>
  </p>
  <p>
    <img src="https://img.shields.io/badge/platform-macOS%2013%2B%20%C2%B7%20Windows%2010%2F11-black" alt="macOS 13+ · Windows 10/11" />
    <img src="https://img.shields.io/badge/license-MIT-blue" alt="MIT" />
    <img src="https://img.shields.io/badge/Swift-SwiftUI-orange" alt="Swift" />
    <a href="https://github.com/ntd4996/agentpet/actions"><img src="https://github.com/ntd4996/agentpet/actions/workflows/ci.yml/badge.svg" alt="CI" /></a>
    <a href="https://github.com/ntd4996/agentpet"><img src="https://img.shields.io/github/stars/ntd4996/agentpet?style=social" alt="GitHub stars" /></a>
    <a href="https://ko-fi.com/ntd4996"><img src="https://img.shields.io/badge/Ko--fi-FF5E5B?logo=ko-fi&logoColor=white" alt="Ko-fi" /></a>
    <a href="https://buymeacoffee.com/ntd4996"><img src="https://img.shields.io/badge/Buy%20me%20a%20coffee-FFDD00?logo=buymeacoffee&logoColor=black" alt="Buy me a coffee" /></a>
  </p>
  <p><b>A desktop pet that reacts while your AI coding agents work , and grows the more you code.</b></p>
  <p>
    <a href="https://agentpet.thenightwatcher.online">Website</a> ·
    <a href="https://agentpet.thenightwatcher.online/install">Install</a> ·
    <a href="https://agentpet.thenightwatcher.online/gallery">Pet gallery</a> ·
    <a href="https://agentpet.thenightwatcher.online/leaderboard">Leaderboard</a> ·
    <a href="https://discord.gg/kzFJKsZav">Discord</a>
  </p>
  <p><b>If AgentPet brightens your workflow, please <a href="https://github.com/ntd4996/agentpet">give it a star</a> , it genuinely helps others find it.</b></p>
  <p>
    <b>English</b> ·
    <a href="docs/readme/README.vi.md">Tiếng Việt</a> ·
    <a href="docs/readme/README.zh-Hans.md">简体中文</a> ·
    <a href="docs/readme/README.ja.md">日本語</a>
  </p>
</div>

---

Run several coding agents at once (Claude Code, Codex, Gemini, Cursor and more) and it gets hard to tell who is **working**, who is **done**, and who is **waiting for your input**. AgentPet answers that at a glance: a menu-bar monitor shows every agent's live state, and a little pixel pet floats on your desktop and reacts to it all.

It is also a **tamagotchi**. The pet is fed by real work , the tokens your agents burn and the sessions they finish , so it earns XP, levels up, unlocks achievements, and evolves as you code. Free, open source, and fully offline unless you choose to connect.

<div align="center">
  <h3>Enjoying AgentPet? Help keep it free.</h3>
  <p>It is built and given away for free. A coffee (or a star) keeps the features coming.</p>
  <p>
    <a href="https://ko-fi.com/ntd4996"><img src="https://img.shields.io/badge/Ko--fi-FF5E5B?style=for-the-badge&logo=ko-fi&logoColor=white" alt="Ko-fi" height="42" /></a>
    &nbsp;
    <a href="https://buymeacoffee.com/ntd4996"><img src="https://img.shields.io/badge/Buy%20me%20a%20coffee-FFDD00?style=for-the-badge&logo=buymeacoffee&logoColor=black" alt="Buy me a coffee" height="42" /></a>
    &nbsp;
    <a href="https://github.com/ntd4996/agentpet"><img src="https://img.shields.io/badge/Star%20on%20GitHub-181717?style=for-the-badge&logo=github&logoColor=white" alt="Star on GitHub" height="42" /></a>
  </p>
</div>

## Table of contents

- [Highlights](#highlights)
- [Features](#features)
- [Supported agents](#supported-agents)
- [Screenshots](#screenshots)
- [Install](#install)
- [Getting started](#getting-started)
- [Usage dashboard](#usage-dashboard)
- [Pets](#pets)
- [Platforms](#platforms)
- [Community ports](#community-ports)
- [Contributors](#contributors)
- [Acknowledgements](#acknowledgements)
- [Support](#support)
- [License](#license)

## Highlights

- 🐾 **Ambient desktop pet** that mirrors your agents' state without breaking your focus.
- 📊 **Menu-bar monitor** with every agent, its project, what it's doing, and a live timer.
- 🎮 **Raise your pet**: real tokens and finished sessions feed it, level it up, and unlock 14 achievements.
- 🗂️ **Per-project pets** and a **per-project token usage dashboard** (daily and monthly).
- 🔌 **11 coding agents** supported out of the box, plus a universal wrapper for anything else.
- ☁️ **Optional web profile, leaderboard, and cross-device restore** , everything works offline if you skip it.
- 🌍 **Localized** in English, Tiếng Việt, 简体中文 and 繁體中文.
- 🍎 **macOS** (native Swift/SwiftUI, notarized) and 🪟 **Windows** (Tauri), both with auto-update.

## Features

**Monitor your agents**

- **Multi-agent monitor** in the menu bar: a live list of every agent with a colored status dot, the project, what it's doing (running tool / reason it's waiting), and a per-state timer counting in real time.
- **At-a-glance icon**: shows how many agents are running, and turns **orange with a count** when one needs your input.
- **Native notifications** when an agent finishes or asks for input, with sounds you can toggle.
- **Reactive, themed speech bubbles** per agent, with a model badge, plus fully custom messages and appearance if you want them.
- **Session history**: the last 90 days of sessions are kept locally so you can look back.

**Raise your companion (tamagotchi)**

- Your pet eats the **real tokens your agents burn** and the **sessions they finish** (including subagents). It earns XP, levels up, and evolves through five stages: Hatchling → Companion → Scout → Hero → Legend.
- **Every pet keeps its own level**, so the more you code with a companion, the more it grows.
- **14 achievements** from real milestones: first session, level-ups, token burns (1M / 10M / 50M), session counts, feeding streaks, a Night Owl badge, and more.
- **Stats HUD**: right-click the pet for a game-style card , level, XP, hunger, a 7-day burn chart, your streak, and your live **Claude / Codex subscription limits read directly from your sign-ins** (no extra tool needed).
- **Break reminder** (off by default) nudges you to step away after long stretches.

**Work across projects**

- **Per-project pets**: assign a companion to a project folder, and that project's XP goes to it.
- **Split pet**: configured projects get their own on-screen pet; everything else shares your main one.
- **Usage dashboard**: see exactly where your tokens go, per project and per agent, day by day and month by month (see below).

**Share and sync (all optional)**

- **Web profile & leaderboard**: sign in with GitHub to show your companions at [agentpet.thenightwatcher.online](https://agentpet.thenightwatcher.online/profile) and climb the community [leaderboard](https://agentpet.thenightwatcher.online/leaderboard) by level, sessions, or tokens.
- **Cross-device restore**: sign in on a second machine (or after a fresh install) and your pets come back at the level you raised them. Progress merges forward only, so it is never undone on either machine.
- **Community pet gallery**: browse thousands of pets, adopt one in a click, submit your own, and request new ones.

AgentPet runs completely offline. Connecting only adds the web profile, leaderboard and cross-device sync , nothing leaves your machine until you sign in.

## Supported agents

Install a hook from **Settings** with one click, or wrap any command.

| Agent | State detail |
| --- | --- |
| Claude Code, Codex, Gemini CLI, opencode, Factory Droid | working · **waiting for input** · done |
| Cursor, Windsurf, Antigravity, GitHub Copilot, Kiro CLI, Pi | working · done |
| GLM (Z.AI) | works through Claude Code automatically |
| **Anything else** | `agentpet run -- <command>` , working while it runs, done when it exits |

## Screenshots

<div align="center">
  <img src="assets/screenshot-hud.png" width="300" alt="Right-click the pet for a stats HUD: level, XP, hunger, 7-day burn and live subscription limits" />
  <p><sub><b>Right-click the pet</b> for a game-style HUD , level, XP, hunger, a 7-day burn chart and your live Claude/Codex limits.</sub></p>
</div>

<table align="center">
  <tr>
    <td align="center" width="50%"><img src="assets/screenshot-menubar.png" width="380" alt="Menu bar monitor" /><br/><sub>Menu-bar monitor , every agent at a glance</sub></td>
    <td align="center" width="50%"><img src="assets/screenshot-care.png" width="380" alt="Pet care tab" /><br/><sub>Care tab , raise your pet with real work</sub></td>
  </tr>
  <tr>
    <td align="center" width="50%"><img src="assets/screenshot-settings.png" width="380" alt="Settings" /><br/><sub>Native, tabbed Settings</sub></td>
    <td align="center" width="50%"><img src="assets/screenshot-pet.png" width="380" alt="Desktop pet" /><br/><sub>The desktop pet</sub></td>
  </tr>
</table>

<div align="center">
  <br/>
  <img src="assets/screenshot-leaderboard.png" width="660" alt="Community leaderboard of raised companions" />
  <p><sub>Community <a href="https://agentpet.thenightwatcher.online/leaderboard">leaderboard</a> , by level, sessions or tokens.</sub></p>
  <img src="assets/demo.gif" width="600" alt="Pet reacting to agent activity" />
</div>

## Install

### macOS , one command

```bash
curl -fsSL https://raw.githubusercontent.com/leduy-it/evolvepet/main/scripts/install.sh | bash
```

Builds the app, installs it to `/Applications`, and launches it. On first run it sets up its bundled evolving pet and **auto-connects tracking for the coding agents you have** (Claude Code, Codex) , nothing else to configure. Requires the Swift toolchain (`xcode-select --install`); if you'd rather not build, use the `.dmg` below.

### macOS , prebuilt .dmg

Grab the latest `AgentPet.dmg` from [Releases](https://github.com/leduy-it/evolvepet/releases/latest), open it, and drag AgentPet to Applications. No toolchain needed. (Notarized builds are published from CI once signed with an Apple Developer ID , see [`scripts/release.sh`](scripts/release.sh).)

### Build from source (macOS)

```bash
git clone https://github.com/leduy-it/evolvepet.git
cd evolvepet
./scripts/install.sh          # build + install + launch, or:
./scripts/build-app.sh release && open build/AgentPet.app
```

Needs Swift 6. A universal (Apple Silicon + Intel) binary needs full Xcode; with only the Command Line Tools the build falls back to a native binary for your machine. The Windows app lives under [`windows/`](windows/) (Tauri + Rust).

## Getting started

1. Launch AgentPet , it lives in the menu bar.
2. Nothing to set up: your evolving pet is already adopted, and tracking auto-connects for the agents you have (Claude Code, Codex). You can change either in **Settings → General**.
3. Run an agent. The pet reacts, levels up as you work, and **transforms when it crosses an evolution threshold** , the menu-bar icon shows who is working or waiting.
4. (Optional) Open **Settings → Care → Sign in with GitHub** to sync your companions and unlock the web profile, leaderboard and cross-device restore.

### Uninstall

1. In **Settings → General**, click **Remove** next to each connected agent (this strips AgentPet's hooks so the agents don't error after the app is gone).
2. Remove the app and its data:

```bash
brew uninstall --cask agentpet          # or drag /Applications/AgentPet.app to Trash
rm -rf ~/.agentpet                        # downloaded pets + local state
rm -f  ~/Library/Preferences/com.agentpet.app.plist
```

## Usage dashboard

Sign in and open the **Usage dashboard** (in your profile menu on the website) to see where your tokens actually go:

- **By project and by agent**, so you can tell which repo and which model is burning the most.
- **Daily and monthly** views, with a chart and per-project / per-agent breakdowns.
- Only the **last folder name** of each project is ever sent, never the full path, and nothing is logged until you connect.

Admins get a community-wide view plus a per-user drill-down.

## Pets

Pets use the open Codex pet-pack format (`pet.json` + a spritesheet). You can:

- **Browse** the online library and adopt a pet in one click (Settings → Pet → Browse pets, or the [web gallery](https://agentpet.thenightwatcher.online/gallery)).
- **Map animations** to states, resize, rename, and customise chat lines.
- **Make your own** and [submit it](https://agentpet.thenightwatcher.online/submit) to the community gallery.

This fork **bundles three evolving pets** (Volt, Sprocket, Pip) so a fresh install is ready to use offline , Volt is adopted by default, and each is a full evolution line that changes form as you level up. The bundled art is original and CC0. You can still browse and adopt any runtime pack from the online library exactly as before.

## Platforms

- **macOS 13 Ventura or later** , native Swift / SwiftUI, notarized, Sparkle auto-update, Homebrew cask. Apple Silicon and Intel.
- **Windows 10 / 11 (64-bit)** , Tauri (Rust), auto-update. Feature parity with macOS.

Under the hood: a Unix-socket daemon receives agent events from lightweight hooks, an on-device store drives the pet, and an optional Astro + Cloudflare Workers/D1 backend powers the web profile, leaderboard and usage dashboard. See [`docs/specs`](docs/specs) for the design.

## Community ports

AgentPet is built for macOS and Windows, but the community has reimagined it elsewhere:

- **Linux (Rust + GTK4)** , [agentpet-linux](https://github.com/tranhuuhuy297/agentpet-linux) by [@tranhuuhuy297](https://github.com/tranhuuhuy297). An independent, from-scratch port for Ubuntu (Claude Code + Codex).

These are separate community projects, not maintained here. Building one? Open an issue and we'll link it.

## Contributors

AgentPet is a community effort. Huge thanks to everyone who has shipped code, pets, translations and ports , see the full [Hall of Fame](https://agentpet.thenightwatcher.online/contributors).

- **[@ntd4996](https://github.com/ntd4996)** , creator and maintainer
- **[@hoangphison](https://github.com/hoangphison)** , co-founder
- ...and many more contributors on the [website](https://agentpet.thenightwatcher.online/contributors) and in the repo's [contributors list](https://github.com/ntd4996/agentpet/graphs/contributors).

Contributions are welcome , features, agent integrations, pets, translations and bug fixes. Open an issue or a pull request.

## Acknowledgements

AgentPet stands on the shoulders of an open community.

- **The idea and the pet-pack format come from [Petdex](https://github.com/crafter-station/petdex)** (MIT). AgentPet is an independent, interoperable client: it reads packs in Petdex's format and can adopt them from Petdex's public API.
- **The pets themselves are the community's.** The gallery mirrors thousands of companions from **Petdex** and **OpenPets**, alongside pets **submitted directly by AgentPet users**. Every pet asset is owned by its respective creator under their own license.
- **Contributors and community ports** (above) shaped much of what AgentPet is today.

The macOS app bundles a curated set of companions from [hatch-pet-plus](https://github.com/leduy-it/hatch-pet-plus). If you hold rights to a character and want it removed, please see our [takedown page](https://agentpet.thenightwatcher.online/legal), and for pets sourced from Petdex, direct takedowns there.

## Support

If AgentPet saves you some tab-hunting:

- ⭐ **[Star the repo](https://github.com/ntd4996/agentpet)** so more people find it.
- ☕ **[Buy me a coffee](https://buymeacoffee.com/ntd4996)** or **[support on Ko-fi](https://ko-fi.com/ntd4996)** to fuel more features.

Built by **[Nguyễn Thành Đạt (@ntd4996)](https://github.com/ntd4996)** and the community.

## License

MIT , see [LICENSE](LICENSE). Application code only; pet assets are not part of this repository and belong to their respective creators.
