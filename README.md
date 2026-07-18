# nayose

A project for record linkage / deduplication ("名寄せ" — matching and merging duplicate records).

In this repository we adopt **Spec-Driven Development (SDD)** — nailing down "what to build" before writing implementation code. Three tools/practices are at the center.

| Tool | Role | In one line |
| --- | --- | --- |
| **Cortex Code (CoCo)** | AI coding agent | The engine that actually reads, writes, and fixes code |
| **cc-sdd** | Spec-driven development harness | Forces requirements → design → tasks → implementation into a mold |
| **grill-me** | Requirements-deep-dive skill | Interrogates you to surface what you *really* want before building |

These are not competitors — they connect as a **single workflow**.

```
Idea / rough request
   │
   ▼  grill-me         … pin down intent, constraints, assumptions via interrogation
   │
   ▼  cc-sdd           … structure into requirements → design → tasks
   │
   ▼  Cortex Code      … implement, review, and debug task by task
   │
   ▼  Working code
```

> 💡 The most expensive failure in AI coding isn't a bug — it's "building the wrong thing, cleanly." This workflow aims to kill misalignment upstream.

> ⚠️ grill-me / cc-sdd do not officially target Cortex Code (they were built for Claude Code and others). CoCo can read the `.claude/` conventions so they may be reusable, but if they don't work, **run the procedure (grill → spec → implement) by hand.** See [docs/cortex-code.md](docs/cortex-code.md) and [docs/workflow.md](docs/workflow.md).

## Documentation

- [docs/workflow.md](docs/workflow.md) — nayose's development workflow combining the three (start here)
- [docs/grill-me.md](docs/grill-me.md) — grill-me: the skill that interrogates requirements out of you
- [docs/cc-sdd.md](docs/cc-sdd.md) — cc-sdd: the spec-driven development harness
- [docs/cortex-code.md](docs/cortex-code.md) — Cortex Code (CoCo): the AI coding agent
- [AGENTS.md](AGENTS.md) — project memory for Cortex Code (the first thing the agent reads)

### Product docs — VendorGuard (Japanese)

The product being built here: multilingual vendor entity resolution + impersonation-invoice detection, as a Snowflake Native App. Submission for the Snowflake CoCo CLI Hackathon 2026.

- [docs/vendorguard-product-plan.md](docs/vendorguard-product-plan.md) — 企画書 (problem, market, personas, competition, roadmap)
- [docs/vendorguard-design.md](docs/vendorguard-design.md) — 技術設計書 (data model, pipeline, autonomous loop, safety design)
- [docs/vendorguard-execution-plan.md](docs/vendorguard-execution-plan.md) — 実行計画書 (15-day milestones, submission checklist)

## Quick start

```bash
# 1. Get Cortex Code (CoCo) if you don't have it. Requires a Snowflake account (free trial available)
curl -LsS https://ai.snowflake.com/static/cc-scripts/install.sh | sh

# 2. Add the spec-driven scaffolding (cc-sdd) to this repo
npx cc-sdd@latest --lang en

# 3. Add the requirements-deep-dive skill (grill-me)
npx skills@latest add satya-janghu/agent-skills/skills/grill-me

# 4. Launch Cortex Code (first run walks you through the Snowflake connection)
cortex
```

For the flow after launch, see [docs/workflow.md](docs/workflow.md).

## Development

The implementation language is **Python (Snowpark)**, pinned to **3.11** — the upper bound of the
range supported by both Snowpark pandas (3.10/3.11) and the Streamlit in Snowflake runtime.
See [ADR-0001](docs/adr/0001-development-harness.md) for the reasoning.

```bash
# One-time setup: create .env from the template and install dependencies
just setup

# Run the same checks CI runs (lint → format → typecheck → test → secret scan)
just verify

# See every available task, grouped
just --list
```

| Check | Tool | Where |
| --- | --- | --- |
| Lint / format | ruff | [ci.yml](.github/workflows/ci.yml) |
| Type check | mypy | [ci.yml](.github/workflows/ci.yml) |
| Tests | pytest | [ci.yml](.github/workflows/ci.yml) |
| Broken relative links in docs | shell | [ci.yml](.github/workflows/ci.yml) |
| Secret scanning (tree + git history) | gitleaks | [security.yml](.github/workflows/security.yml) |
| Dependency vulnerabilities | pip-audit | [security.yml](.github/workflows/security.yml) |
| Static analysis | CodeQL | GitHub Code scanning default setup ([ADR-0002](docs/adr/0002-codeql-default-setup.md)) |
| Dependency updates | Dependabot | [dependabot.yml](.github/dependabot.yml) |

All GitHub Actions are SHA-pinned and run with least-privilege `permissions`.
Security policy and the application's safety design: [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE) © 2026 godhuu0505
