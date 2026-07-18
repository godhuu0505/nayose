# Documentation index

Development docs for nayose. Read [workflow.md](workflow.md) first, then dive into each tool's details as needed.

| Document | Contents |
| --- | --- |
| [workflow.md](workflow.md) | **Start here.** The development workflow combining the three tools |
| [grill-me.md](grill-me.md) | The Agent Skill that interrogates requirements out of you |
| [cc-sdd.md](cc-sdd.md) | Spec-driven development harness (requirements → design → tasks) |
| [cortex-code.md](cortex-code.md) | The foundation AI coding agent (Cortex Code / CoCo) |
| [../AGENTS.md](../AGENTS.md) | Project memory for Cortex Code |

## Big picture

```
grill-me (what) → cc-sdd (the how-to-build spec) → Cortex Code (implementation)
```

At each stage a human reviews and approves before moving on. See [workflow.md](workflow.md) for details.
