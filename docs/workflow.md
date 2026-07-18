# nayose development workflow (grill-me → cc-sdd → Cortex Code)

This repository's standard way of working: three tools/practices connected as a single pipeline.

```
┌─────────────┐   ┌─────────────┐   ┌──────────────┐
│  grill-me   │   │   cc-sdd    │   │  Cortex Code │
│ pin intent  │──▶│ structure   │──▶│ implement &  │
│ .grill/*.md │   │ into a spec │   │   verify     │
└─────────────┘   └─────────────┘   └──────────────┘
      WHAT?            HOW (spec)          BUILD
```

- **grill-me** = draws out *what* to build (intent, constraints) from a human
- **cc-sdd** = turns that into EARS requirements, design, and tasks
- **Cortex Code (CoCo)** = implements and verifies the approved tasks

For each tool, see [grill-me.md](grill-me.md) / [cc-sdd.md](cc-sdd.md) / [cortex-code.md](cortex-code.md).

> ⚠️ **Tool support status:** grill-me / cc-sdd are Agent Skills built for Claude Code and others, and **do not officially target Cortex Code (CoCo)**. CoCo can read the `.claude/skills/` convention, so generated skills may be reusable — but if they don't work, the essence is to **run the grill → spec → implement procedure by hand.** The steps below assume the "slash commands are available" case.

## Setup (first time only)

```bash
# Cortex Code (CoCo) itself. Requires a Snowflake account (free trial available)
curl -LsS https://ai.snowflake.com/static/cc-scripts/install.sh | sh
cortex --version

# The spec-driven scaffolding (cc-sdd). Generates .kiro/ and .claude/skills/
npx cc-sdd@latest --lang en

# The requirements-deep-dive skill (grill-me)
npx skills@latest add satya-janghu/agent-skills/skills/grill-me
```

> cc-sdd / grill-me place their output under `.claude/skills/`. Because CoCo can read that convention, it may pick them up as-is (verify). If CoCo doesn't recognize them, run each skill's steps manually.

## Step by step

### 0. Launch Cortex Code

```bash
cd nayose
cortex          # first run: authenticate to Snowflake via the connection wizard
```

### 1. grill-me — surface the intent

```
/grill-me I want to build a record-linkage feature for the customer master
```

It presses you with a Q&A back-and-forth, and the conclusion lands in `.grill/<slug>.md` (Intent / Constraints / Key Decisions / Open Questions …). If the skill isn't available, work through the same lenses (intent, constraints, assumptions, rejected alternatives) in conversation and write up `.grill/<slug>.md` yourself.

**Gate:** read `.grill/<slug>.md` yourself, and move on only once you're satisfied with the direction.

### 2. cc-sdd — structure it into a spec

Feed the contents of `.grill/<slug>.md` in and generate from requirements onward.

```
/kiro-spec-init customer-record-linkage
/kiro-spec-requirements    # paste/reference the grill-me conclusion → EARS requirements
/kiro-spec-design          # architecture, file-layout plan
/kiro-spec-tasks           # break down into implementation tasks
```

**Gate (each stage):** a human reviews and approves `.kiro/specs/<name>/requirements.md` → `design.md` → `tasks.md` before the next stage. Not skipping this is the key to avoiding accidents.

### 3. Cortex Code — implement

```
/kiro-impl        # autonomous implementation task by task (TDD, review per task)
```

Or drive it one task at a time with ordinary requests like "implement #1 in tasks.md." **Review after each task**, check the diff, then commit.

### 4. Verify and commit

- Run tests and type checks, and verify by actually running it.
- Check that the change satisfies the spec (the acceptance criteria in `requirements.md`).
- Commit if it's good. If it's off, go back to `tasks.md` / `design.md`.

## When, and how far, to go (calibrating effort)

| Change size | How to proceed |
| --- | --- |
| Small fixes / typos in 1–few files | No workflow needed. Ask Cortex Code directly |
| Feature work involving criteria or spec | Full course: grill-me → cc-sdd → implement |
| Impact unclear / many open questions | Lean hard on grill-me first; a human drives the design |

> As a rule of thumb, "changes touching four or more files" and "refactors with a consistent end state" are worth writing a spec for.

## Common pitfalls

- **Don't skip the gates.** Running `/kiro-impl` while requirements are vague just means being wrong faster.
- **Don't offload thinking to grill-me.** A human holds the design skeleton; think before you answer its questions.
- **Spec is the single source of truth.** If a decision comes up mid-implementation, update `design.md` / `requirements.md` first rather than deciding verbally.
- **Command names are version-dependent.** Check which commands are available in your CoCo session with `/help`. If a skill isn't recognized, switch the procedure to manual operation.
- **Mind the Snowflake dependency.** CoCo assumes a Snowflake account and is optimized for data workflows. If nayose is a non-Snowflake setup, reconsidering this foundation itself is an option (see the prerequisites in [cortex-code.md](cortex-code.md)).

## Related documents

- [grill-me.md](grill-me.md)
- [cc-sdd.md](cc-sdd.md)
- [cortex-code.md](cortex-code.md)
- [../AGENTS.md](../AGENTS.md)
