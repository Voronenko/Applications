# AppImage Updater

Checks installed AppImages for updates and offers to download new versions.

```
~/Applications/
├── Makefile
├── *.AppImage                          (your existing AppImages)
└── appimage-updater/
    ├── lib/
    │   └── common.sh                   (shared functions: version compare, download, backup, etc.)
    └── apps/
        ├── aider-desk.sh               ← hotovo/aider-desk
        ├── arduino.sh                  ← arduino/arduino-ide
        ├── bruno.sh                    ← usebruno/bruno
        ├── buzz.sh                     ← block/buzz
        ├── dbgate.sh                   ← dbgate/dbgate
        ├── logseq.sh                   ← logseq/logseq
        ├── mattermost.sh               ← mattermost/desktop
        ├── mqtt-explorer.sh            ← thomasnordquist/MQTT-Explorer
        ├── nextcloud.sh                 ← download.nextcloud.com (web scraper)
        ├── obsidian.sh                 ← obsidianmd/obsidian-releases
        ├── openra-dune-2000.sh         ← OpenRA/OpenRA (per-mod script)
        ├── openra-red-alert.sh         ← OpenRA/OpenRA (per-mod script)
        ├── openra-tiberian-dawn.sh     ← OpenRA/OpenRA (per-mod script)
        ├── orca.sh                     ← stablyai/orca (asar version probe)
        ├── redis-insight.sh            ← RedisInsight/RedisInsight (asar version probe)
        ├── smplayer.sh                 ← smplayer-dev/smplayer
        ├── strata.sh                   ← Niko1221/Strata
        ├── t3-code.sh                  ← pingdotgg/t3code
        ├── teams-for-linux.sh          ← IsmaelMartinez/teams-for-linux
        ├── veracrypt.sh                ← veracrypt/VeraCrypt
        ├── via.sh                      ← the-via/releases
        └── zcode.sh                    ← zcode.z.ai (web scraper)
```

## Requirements

- `curl` and `jq`
- GitHub token for authenticated API requests (avoids rate limits)

## Usage

```bash
# Check and update all applications
make

# Update a single application
make aider-desk
make -C ~/Applications obsidian
make -C ~/Applications redis-insight

# Check multiple specific apps
make -C ~/Applications logseq dbgate veracrypt
```

Set `GITHUB_TOKEN` to avoid rate limits:

```bash
export GITHUB_TOKEN=$(gh auth token)
make -C ~/Applications
```

The Makefile auto-detects the token from `gh auth token` if available.

## Available targets

| Target | Application |
|--------|------------|
| `aider-desk` | Aider Desk |
| `arduino` | Arduino IDE |
| `bruno` | Bruno |
| `buzz` | Buzz |
| `dbgate` | DbGate |
| `logseq` | Logseq |
| `mattermost` | Mattermost Desktop |
| `mqtt-explorer` | MQTT Explorer |
| `nextcloud` | Nextcloud |
| `obsidian` | Obsidian |
| `openra-dune-2000` | OpenRA: Dune 2000 |
| `openra-red-alert` | OpenRA: Red Alert |
| `openra-tiberian-dawn` | OpenRA: Tiberian Dawn |
| `orca` | Orca |
| `redis-insight` | Redis Insight |
| `smplayer` | SMPlayer |
| `strata` | Strata |
| `t3-code` | T3 Code |
| `teams-for-linux` | Teams for Linux |
| `veracrypt` | VeraCrypt |
| `via` | VIA |
| `zcode` | ZCode |
| `all` | All of the above |

## Applications

### Aider Desk

Desktop companion for [Aider](https://github.com/paul-gauthier/aider), the AI pair-programming tool that edits code in your local git repo from chat. Aider Desk wraps that workflow in a GUI so you can drive AI-assisted coding sessions without living in the terminal.

### Arduino IDE

The official Arduino IDE 2.x — editor, board manager, library manager, and serial monitor/plotter for compiling and uploading sketches to Arduino and compatible boards.

### Bruno

Open-source IDE for exploring and testing APIs, a lightweight offline-first alternative to Postman/Insomnia. Requests are stored as plain-text files so collections version cleanly in git.

### Buzz

Free, open-source collaboration platform from Block where humans and AI agents work together in a shared workspace. Channels, threads, direct messages, voice, media sharing, code repositories, and automated workflows, built on the Nostr protocol — familiar if you've used Slack or Discord.

### DbGate

Cross-platform database manager for MySQL, PostgreSQL, SQL Server, MongoDB, SQLite and others (also runs as a web app). Table designer, SQL editor with autocomplete, ER diagrams, and import/export across engines.

### Logseq

Privacy-first, open-source knowledge management and collaboration platform. A local-first outliner/note-taking app with backlinks, tasks, and whiteboards; your data stays in plain Markdown files on disk.

### Mattermost Desktop

Desktop client for Mattermost, the self-hostable open-source team-messaging platform (an alternative to Slack). Wraps channels, DMs, calls, and playbooks in a native window with notifications.

### MQTT Explorer

All-round MQTT client that gives you a structured, hierarchical overview of topics. Subscribe, publish, plot numeric payloads, and debug brokers and IoT devices without writing throwaway scripts.

### Nextcloud

Desktop sync client for Nextcloud, the self-hosted file storage and collaboration platform. Syncs files between your machine and your Nextcloud server with selective sync, conflict handling, and end-to-end encryption. The GitHub repo publishes no release assets, so the updater scrapes the official download server (`download.nextcloud.com/desktop/releases/Linux`) instead — same approach as ZCode.

### Obsidian

Local-first Markdown knowledge base for notes, backed by a large community plugin and theme ecosystem. Notes live as plain files in a vault, linked together into a graph you own and can sync yourself.

### OpenRA: Dune 2000

Open-source reimplementation of Westwood's Dune 2000, running on the modern OpenRA engine with online multiplayer, replays, and updated UI. One of three per-mod scripts — each installs and versions its own AppImage independently. OpenRA AppImages carry no version in the filename, so the updater asks the engine binary (`--version` prints e.g. `release-20231010`, matching the GitHub tag). Playtest prereleases are frequent, so lookups use the stable-only helper with a 10-release window.

### OpenRA: Red Alert

Open-source reimplementation of Command & Conquer: Red Alert on the OpenRA engine — base building, ore harvesting, and multiplayer as you remember it, with modern resolution and networking. Version detection and playtest handling identical to the Dune 2000 script.

### OpenRA: Tiberian Dawn

Open-source reimplementation of the original Command & Conquer (Tiberian Dawn) on the OpenRA engine — GDI vs Nod with multiplayer and skirmish. Version detection and playtest handling identical to the Dune 2000 script.

### Orca

Run a fleet of coding bots with your own subscriptions (Claude Code, Codex, Grok, Agy, and more) from one surface. Available on desktop, mobile, and remote runtimes, so agents keep working from anywhere. The AppImage filename carries no version, so the updater reads it from `package.json` inside the bundled `app.asar`.

### Redis Insight

The official Redis GUI by Redis. Browse keys, run and profile queries, manage streams and time series, and monitor memory and performance across local and cloud Redis deployments. Like Orca, its version lives inside the bundled `app.asar` rather than the filename.

### SMPlayer

Free media player for Windows, Linux, and macOS with built-in YouTube support. Remembers playback position per file and plays practically any codec via MPV/MPlayer backends.

### Strata

One-click local LLM inference on consumer hardware: install the AppImage and you get the Strata inference engine (Qwen, Inkling, Ling models) plus an OpenAI/Anthropic-compatible API on localhost with optional image input — no cloud account or GPU-cluster setup required.

### T3 Code

Open-source control plane for coding agents — orchestrate Claude Code, Codex, and others from one surface spanning desktop, web, and phone. Bring your own subscriptions; every client shows the same threads. Newer releases ship an unversioned `T3-Code-x86_64.AppImage`, so the updater asks the binary itself for its version.

### Teams for Linux

Unofficial Microsoft Teams client for Linux. Joins meetings, chats, and calls where the official client is unavailable or unwanted, packaged as a community-maintained Electron app.

### VeraCrypt

Disk encryption with strong security based on TrueCrypt. Creates encrypted volumes, encrypts whole partitions or system drives, and supports hidden volumes for plausible deniability.

### VIA

Configurator for VIA/QMK-compatible mechanical keyboards — remap keys, layers, lighting, and macros from a GUI instead of flashing firmware by hand. Ships as `via-X.Y.Z-linux.AppImage` from the `the-via/releases` repo (the installed file may carry a distro hash suffix, which the version regex tolerates).

### ZCode

Z.ai's desktop agent harness that combines GLM models with leading AI coding agents and your existing tools, so you can plan, code, review, and deploy without friction. It has no GitHub releases feed, so the updater scrapes the version and download URL from the zcode.z.ai website instead.

## Manually managed (no updater script)

These AppImages live in `~/Applications` but are installed/updated by hand:

- **Bitwarden** — open-source password manager.
- **Cursor** — AI-first code editor (pinned at 0.45.14).
- **solidtime** — open-source time tracker for freelancers and agencies (projects, tasks, clients, billing).
- **superProductivity** — to-do list, habit tracker, and time tracker in one.
