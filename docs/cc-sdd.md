# cc-sdd

A minimal harness (npm package) that brings **Spec-Driven Development** to agents like Claude Code. It aims to turn approved specs into "long-running autonomous implementation." It uses a Kiro-compatible spec format.

- Repository (upstream): https://github.com/gotalab/cc-sdd
- npm: https://www.npmjs.com/package/cc-sdd

> ⚠️ cc-sdd is a community tool with several forks. This document is based on upstream `gotalab/cc-sdd` (v3 line, Agent Skills approach). Check the latest README before adopting.
>
> ⚠️ **Cortex Code (CoCo) is not among the officially supported agents** (as of v3: Claude Code / Codex 〈stable〉, Cursor / Copilot / Windsurf / OpenCode / Gemini CLI / Antigravity 〈beta〉). That said, the `.claude/skills/` (`/kiro-*`) that cc-sdd generates for Claude Code may be picked up by CoCo, which reads the `.claude/` convention (verify). If they aren't recognized, switch to **running the spec documents in `.kiro/specs/` (requirements / design / tasks) by hand**. The spec format itself is agent-agnostic, so this manual operation doesn't diminish the value of SDD.

## Why use it

With "rough instruction → straight to implementation," the AI will confidently build **the wrong thing**. Before implementing, cc-sdd

```
requirements (what) → design (how) → tasks (steps)
```

**leaves these as documents** and inserts a human review at each stage, preventing that accident. The spec files become the "single source of truth" so the agent doesn't get lost.

## Install

Run at the root of this repository (example generating in English).

```bash
# For Claude Code, in English
npx cc-sdd@latest --lang en

# Other agents, for example
npx cc-sdd@latest --codex-skills --lang en
npx cc-sdd@latest --cursor-skills --lang zh-TW
```

Supported agents (as of v3): Claude Code / Codex (stable), Cursor / GitHub Copilot / Windsurf / OpenCode / Gemini CLI / Antigravity (beta). Supported languages: English, Japanese, Chinese, and many more.

## What gets generated (file layout)

```
.kiro/
├── specs/       … per-feature specs (requirements / design / tasks)
├── steering/    … standing project guidance (below)
└── settings/
    ├── templates/  … document templates
    └── rules/      … generation rules
.claude/skills/  … Claude Code skills (/kiro-* commands). CoCo may reuse them since it reads the .claude/ convention (verify)
```

## Slash commands (skills)

| Command | Role |
| --- | --- |
| `/kiro-discovery` | Entry point for new work. Takes a rough request and organizes it into a brief / roadmap |
| `/kiro-spec-init` | Creates the container for a new spec |
| `/kiro-spec-requirements` | Generates **EARS-format** requirements (with acceptance criteria) |
| `/kiro-spec-design` | Architecture, Mermaid diagrams, file-layout plan |
| `/kiro-spec-tasks` | Breaks down into implementation tasks (with dependency / boundary notes) |
| `/kiro-impl` | Autonomously implements approved tasks (TDD: RED→GREEN, review per task) |
| `/kiro-steering` | Creates/updates steering (project memory) |
| `/kiro-validate-gap` | Verifies gaps and omissions in the spec |

> Command names change by version (older form: colon-separated like `/kiro:spec-init`). After adopting, check which commands actually landed with `/help`.

## Standard workflow

```
/kiro-discovery      organize the idea into a brief
      │  ← human checks & approves
/kiro-spec-requirements   "what" in EARS
      │  ← human checks & approves
/kiro-spec-design         design "how to build"
      │  ← human checks & approves
/kiro-spec-tasks          break into steps
      │  ← human checks & approves
/kiro-impl                implement task by task
```

The **approval gate** at each stage is the crux. Not letting the next stage start before the previous one is locked prevents rework.

## What is EARS format

A notation for writing requirements without ambiguity. It fits them into the pattern "when …, the system shall …".

```
WHEN an input record contains an un-normalized name,
THE SYSTEM SHALL normalize full-/half-width and old kanji forms before generating the match key.
```

Matching logic like nayose's lives and dies by its decision conditions, so locking down acceptance criteria in EARS first pays off greatly in this domain.

## steering (project memory)

Standing guidance placed under `.kiro/steering/`. Writing down the project's scope, tech stack, naming conventions, and so on means you don't have to re-explain context across sessions. It plays a role close to Cortex Code's [AGENTS.md](../AGENTS.md), and the two are used together.

## Where it fits in nayose

The basic shape is: after pinning down intent with grill-me, feed that conclusion in as input to `/kiro-spec-requirements` and onward. For the integration, see [workflow.md](workflow.md).
