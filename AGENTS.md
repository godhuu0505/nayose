# AGENTS.md

The standing instructions Cortex Code (CoCo) reads first when working in this repository.
CoCo automatically loads `AGENTS.md` from the project root (`.cortex/AGENTS.md` / `.claude/AGENTS.md` also work). Any other AGENTS.md-compatible agent can share these instructions too.

## About this project

- **nayose** = a project for record linkage / deduplication ("名寄せ").
- Currently in the documentation stage. Implementation code is yet to come.
- Development follows **Spec-Driven Development (SDD)**.

## Development workflow (important)

Before starting implementation, proceed in this order as a rule. Details in [docs/workflow.md](docs/workflow.md).

1. **grill-me** — if requirements are vague, use `/grill-me` to surface intent, constraints, and assumptions (conclusions land in `.grill/<slug>.md`).
2. **cc-sdd** — turn them into a spec via `/kiro-spec-requirements` → `/kiro-spec-design` → `/kiro-spec-tasks` (`.kiro/specs/`).
3. **Implement** — build task by task, with a **review after each task**.

> ⚠️ grill-me / cc-sdd are Agent Skills originally built for Claude Code and others, and **do not officially target CoCo**. However, CoCo also reads the `.claude/skills/` and `.claude/agents/` conventions, so generated skills may still be usable. If they don't work, the essence is to **run the procedure (grill → spec → implement) by hand**. See [docs/cortex-code.md](docs/cortex-code.md).

### Rules

- **Don't skip the gates.** Do not start implementing before requirements and design are approved.
- **Treat the spec as the single source of truth.** If a decision comes up mid-implementation, don't settle it verbally — update `requirements.md` / `design.md` first, then proceed.
- **State the matching criteria in the spec.** The boundaries for match / no-match / hold, how to handle notation variants, and whether to tolerate false merges or missed matches must be decided in docs before code.
- Changes touching four or more files, or refactors with a consistent end state, must be spec'd before you start. Typos and small fixes are exempt.

## Commit / PR

- Commit and push only when the user asks.
- Before committing or opening a PR, run tests and type checks, and verify by actually running it.

## References

- [docs/workflow.md](docs/workflow.md) — development workflow
- [docs/cortex-code.md](docs/cortex-code.md) — setting up and using Cortex Code (CoCo)
- [docs/grill-me.md](docs/grill-me.md) / [docs/cc-sdd.md](docs/cc-sdd.md)
