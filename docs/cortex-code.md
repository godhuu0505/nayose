# Cortex Code (CoCo)

Snowflake's official **agentic coding CLI** (renamed **CoCo** at Snowflake Summit 2026). In the terminal it reads, writes, and edits code, runs SQL/DDL, generates data pipelines and dashboards, handles files, and does Git operations. What sets it apart from generic agents is that it understands Snowflake's catalog, semantics, and governance (RBAC).

In nayose, CoCo is the "foundation" that [cc-sdd](cc-sdd.md) and [grill-me](grill-me.md) (the practice) sit on top of.

- Official docs: https://docs.snowflake.com/en/user-guide/cortex-code/cortex-code
- CoCo CLI reference: https://docs.snowflake.com/en/user-guide/cortex-code/cortex-code-cli
- Product page: https://www.snowflake.com/en/product/features/cortex-code/

> ⚠️ **Prerequisite: a Snowflake account.** CoCo connects to a Snowflake account to run and is optimized for Snowflake data workflows (dbt / SQL / notebooks, etc.). Pricing is an individual subscription of **$20/user/month** (30-day free trial), or token-based pay-as-you-go for existing Snowflake customers. Note that if nayose is not built on Snowflake, CoCo may be a poor fit as a general-purpose coding agent.

## Sign up

- Free trial: https://signup.snowflake.com/cortex-code (30 days from signup)
- Standard account: https://signup.snowflake.com/

## Install

**macOS / Linux / WSL:**

```bash
curl -LsS https://ai.snowflake.com/static/cc-scripts/install.sh | sh
cortex --version   # verify
```

**Windows (PowerShell):**

```powershell
irm https://ai.snowflake.com/static/cc-scripts/install.ps1 | iex
```

The `cortex` executable installs to `~/.local/bin` (Unix) / `%LOCALAPPDATA%\cortex` (Windows).

## Authenticate and launch

```bash
cd /path/to/nayose
cortex          # start an interactive session
```

On first run a setup wizard appears. Pick an existing connection from `~/.snowflake/connections.toml` (shared with the Snowflake CLI), or create a new one. Authentication methods:

- **Browser SSO (externalbrowser)** — for interactive use
- **PAT (Programmatic Access Token)** — for headless / automation (the most secure and convenient)

Check the connection with `/status` (shows role, warehouse, DB, schema).

## AGENTS.md (project memory)

`AGENTS.md` at the repo root is the standing instruction file loaded automatically at the start of a session. Put coding conventions, architecture, and things you *don't* want done in it, and you won't have to re-explain them every time.

| Scope | Path |
| --- | --- |
| Project | `<repo>/AGENTS.md` (`.cortex/AGENTS.md` / `.claude/AGENTS.md` also work) |
| Subdirectory | An `AGENTS.md` can live at each level (multiple files supported) |

nayose's project memory is at [../AGENTS.md](../AGENTS.md).

## Extensibility (skills / subagents / hooks / MCP)

CoCo has an extension mechanism in the same family as Claude Code, and **it can also read the `.claude/` conventions**.

| Feature | Path | Format |
| --- | --- | --- |
| Skills | `.cortex/skills/<name>/SKILL.md` or `.claude/skills/<name>/SKILL.md` (project) / `~/.snowflake/cortex/skills/` (global) | `SKILL.md` + YAML frontmatter |
| Subagents | `.cortex/agents/*.md` or `.claude/agents/*.md` (project) / `~/.claude/agents/` (user) | `.md` + YAML frontmatter |
| Hooks | `.cortex/settings.local.json` (local) / `.cortex/settings.json` (project) / `~/.snowflake/cortex/hooks.json` (global) | JSON + shell scripts |
| MCP | `~/.snowflake/cortex/mcp.json` (global only) | JSON |

> Priority (high → low): local → project → user → global.

Thanks to this `.claude/` compatibility, skills that [grill-me](grill-me.md) and [cc-sdd](cc-sdd.md) generate under `.claude/skills/` may be picked up by CoCo as-is (neither is an official CoCo target, so verify behavior).

## Permissions and safety

CoCo asks for confirmation before editing files or running commands. It won't perform destructive/irreversible actions or anything that publishes externally without explicit approval. For CI / automation, list allowed commands in the settings (`settings.json`) up front to cut down on prompts. Snowflake-side operations also obey RBAC (role permissions).

## Where it fits in nayose

1. Launch `cortex`.
2. If requirements are still vague, pin down intent using the [grill-me](grill-me.md) approach (use `/grill-me` if available, otherwise interrogate manually).
3. Once settled, turn it into a spec with [cc-sdd](cc-sdd.md)'s `/kiro-spec-*` (same as above — run the steps by hand if the skill isn't available).
4. Implement task by task and review as you go.

For the detailed hand-off steps, see [workflow.md](workflow.md).
