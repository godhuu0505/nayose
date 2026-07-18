# grill-me

An Agent Skill for having the AI **interrogate** you before you start building. Hand it a rough idea and the agent becomes a **relentless interviewer**, firing questions until intent, constraints, assumptions, and rejected alternatives are all on the table.

- Origin (the originator that went viral, Matt Pocock): https://www.aihero.dev/skills-grill-me
- Implementation (supports Claude Code / Cursor / Codex, etc.): https://github.com/satya-janghu/agent-skills/tree/main/skills/grill-me

> ⚠️ **Cortex Code (CoCo) is not an official target.** However, CoCo reads the `.claude/skills/` convention, so placing it at the Claude Code path in the table below may let CoCo pick it up (verify). If it isn't recognized, **run the interrogation manually** using the lenses under "How it works" below, and write up the conclusion yourself into `.grill/<slug>.md`.

## The problem it solves

> The most expensive failure in AI coding isn't a "bug." It's **building the wrong thing, and building it well.**

Explain a feature in two sentences → the agent nods and writes 300 lines → you see the diff and only *then* realize "that's not what I meant." grill-me kills this "starting too early." Many assistants ask too few questions and are quick to say "I'm ready to start." grill-me forces the opposite.

## Install

```bash
# satya-janghu edition (open agent-skills format, multi-agent)
npx skills@latest add satya-janghu/agent-skills/skills/grill-me

# Matt Pocock edition (global install)
npx skills add mattpocock/skills --skill=grill-me -y -g
```

Where to place it if you're doing it manually:

| Target | Path |
| --- | --- |
| Cortex Code (project) | `<repo>/.cortex/skills/grill-me/SKILL.md` (`.claude/skills/…` also works) |
| Cortex Code (global) | `~/.snowflake/cortex/skills/grill-me/SKILL.md` |
| Claude Code (project) | `<repo>/.claude/skills/grill-me/SKILL.md` |
| Cursor | `<repo>/.cursor/skills/grill-me/SKILL.md` |

## Usage

Inside a Cortex Code (CoCo) session, invoke it with the target attached.

```
/grill-me I want to design the match-decision rules for record linkage
```

Natural language triggers it too: "grill me on …", "interview me about …", "pressure-test this …".

## How it works

- **One question at a time, with a recommended answer** — doesn't ask on a blank slate; attaches a straw-man proposal to draw out a reaction.
- **Depth-first** — digs one point to the bottom before moving sideways.
- **Pushes on ambiguity and contradictions** — won't let you slide with "OK." For half-answers it presents a strawman and presses.
- **Looks up answers already in the code** — doesn't ask what it can find; reads the code to fill in.
- **Hidden analytical lenses** — changes angle via first principles, pre-mortem, steelman, five-whys, etc.
- **Termination condition** — stops once you're "in a state to take the next concrete action."

## Output

The satya-janghu edition records the session's conclusion to **`<cwd>/.grill/<slug>.md`**. It includes:

- Intent
- Constraints
- Key Decisions
- Surfaced Assumptions
- Open Questions
- Out-of-Scope

This `.grill/<slug>.md` becomes a **high-quality input** for the next stage, [cc-sdd](cc-sdd.md)'s `/kiro-spec-requirements`.

## Things to keep in mind

- **Don't offload the design.** grill-me is a tool for drawing out your thinking, not magic that thinks for you.
- Don't answer its questions with an instant "OK" — **think it through yourself** first. A human drives where the discussion goes.
- The spin-off skill `/grill-with-docs` is suited to fitting an implementation plan onto an existing codebase (recommended for code-heavy situations).

## Where it fits in nayose

Record linkage is all about the criteria for "how far do we treat records as the same person." Before implementing, use `/grill-me` to surface points like:

- the boundaries for match / no-match / hold
- how to handle notation variants (full-/half-width, old kanji forms, abbreviations)
- whether to tolerate false merges or missed matches

Nailing these down first makes the downstream spec and implementation far more stable. For the hand-off to the next stage, see [workflow.md](workflow.md).
