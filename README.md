# Taisage CLI (`taisage`)

[![Release](https://img.shields.io/github/v/release/taikoris/taisage?style=flat-square&label=release)](https://github.com/taikoris/taisage/releases)
[![Node.js](https://img.shields.io/badge/node-%3E%3D22.0.0-brightgreen?style=flat-square)](https://nodejs.org)
[![Protocols](https://img.shields.io/badge/protocols-OpenAI%20%7C%20Anthropic%20%7C%20Gemini%20%7C%20MCP%20%7C%20ACP-blue?style=flat-square)](#key-capabilities)

Taisage (`taisage` / `taisage-cli`) is a unified agentic coding assistant that lives in your terminal. Connect **Taisage Gateway**, **OpenAI** (Chat Completions & Responses), **Anthropic**, **Google Gemini**, **Felo**, **OpenRouter**, **Groq**, **DeepSeek**, **Ollama**, or any OpenAI/Claude-compatible router with a single setup wizard and work across repositories with sandboxed tools, checkpoints, hooks, skills, MCP servers, parallel git-worktree swarms, and server-side policy/feature controls.

> This repository hosts public documentation, release installers, issue tracking, plugin & hook guides, devcontainer setup, and changelogs for Taisage CLI.

---

## Install

### Quick Install (Linux / macOS, requires Node.js >= 22)

```bash
curl -fsSL https://raw.githubusercontent.com/taikoris/taisage/main/install.sh | bash
```

This installs the `v0.1.0` single-file release bundle to `~/.local/share/taisage` and links both `taisage` and `taisage-cli` into `~/.local/bin`.

### Manual Release Install

Download `taisage-v0.1.0.tar.gz` from [GitHub Releases](https://github.com/taikoris/taisage/releases):

```bash
mkdir -p ~/.local/share/taisage ~/.local/bin
tar -xzf taisage-v0.1.0.tar.gz -C ~/.local/share/taisage
ln -sf ~/.local/share/taisage/taisage.mjs ~/.local/bin/taisage
ln -sf ~/.local/share/taisage/taisage.mjs ~/.local/bin/taisage-cli
taisage --help
```

---

## Quick Start

1. Launch interactive TUI mode inside any project:
   ```bash
   taisage
   ```
2. Configure your API & SDK inside the TUI using `/setup`, or connect directly from the terminal:
   ```bash
   # Unified router / auto-detection
   taisage connect https://openapi.felo.ai <YOUR_API_KEY> claude-sonnet-4

   # Taisage Gateway
   taisage login <TAISAGE_API_KEY> https://your-gateway.example/v1
   ```
3. Run headless automation, check plan entitlements/updates, or start editor integrations:
   ```bash
   taisage status
   taisage update
   taisage exec "Audit auth middleware and add unit tests" --auto-lint --auto-test
   taisage models
   taisage daemon --port 4096
   taisage acp
   taisage app-server
   ```

---

## Key Capabilities

- **Four Execution Modes (`build` | `plan` | `architect` | `auto`):** Explore read-only in `plan`, edit and verify in `build`, separate planning & editing models in `architect`, or run autonomously in `auto`.
- **Universal Multi-SDK & Auto-Router Support:** Native support for OpenAI Chat Completions (`/v1/chat/completions`), OpenAI Responses (`/v1/responses`), Anthropic Messages (`/v1/messages`), Google Gemini, and automatic per-model protocol routing (`auto`).
- **Server-Side Release & Feature Control:** Live version manifest (`/api/cli/manifest`), minimum supported version enforcement, plan-tiered feature lock/unlock (`/api/cli/entitlements`), remote kill switches, and `/status` + `/update` commands.
- **Fullscreen Dual-Panel TUI:** Independent mouse-wheel and keyboard scrolling across the left conversation timeline and right inspector sidebar (`Session`, `Tasks`, `Files`, `Runtime`), inline diffs, `/setup` wizard, and 5-option permission prompts (`Allow once`, `Allow session`, `Always allow`, `Always allow all`, `Deny`).
- **Repository Map & Project Rules:** Symbol-level repo map indexing plus automatic loading of `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.taisage/rules.md`, and `.ccode/rules.md`.
- **Deterministic Hooks, Skills & MCP:** `SessionStart`, `UserPromptSubmit`, `PreToolUse`, `PostToolUse`, and `Stop` hooks (`command`, `http`, `prompt`), `SKILL.md` skills, custom agent profiles, `.mcp.json` servers, and declarative YAML/JSON recipes.
- **Git Checkpoints & Parallel Swarms:** Automatic pre-edit file snapshots with `/undo`, `/diff`, `/commit`, branching JSONL sessions (`/tree`, `/branch`, `/compact`), and isolated git-worktree `/swarm` execution.
- **IDE & Headless Protocols:** Built-in ACP stdio server (`taisage acp`), JSON-RPC 2.0 `app-server`, and persistent HTTP+SSE `daemon`.

---

## Extensions, Plugins & Examples

- [Plugins, Skills, Hooks & MCP Guide](./plugins/README.md)
- [Example YAML Recipe](./examples/recipes/security-review.yaml)
- [Example Hooks & MCP Configuration](./examples/hooks/taisage-config.example.json)
- [DevContainer Configuration](./.devcontainer/devcontainer.json)

---

## Reporting Bugs & Security

- Open bug reports or feature requests via [GitHub Issues](https://github.com/taikoris/taisage/issues).
- Please review [SECURITY.md](./SECURITY.md) before disclosing security vulnerabilities.
- See [CHANGELOG.md](./CHANGELOG.md) for version history and [CONTRIBUTING.md](./CONTRIBUTING.md) to contribute docs, recipes, skills, or plugins.
