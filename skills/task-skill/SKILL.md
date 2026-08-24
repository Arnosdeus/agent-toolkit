---
name: task-skill
description: Execute coding tasks with repository inspection, scoped planning, incremental implementation, proportional verification, regression review, and an exact handoff summary.
---

# Task Skill

1. Restate the requested outcome and constraints; inspect the repository and all applicable instructions.
2. Identify relevant files, architecture, dependencies, existing commands, and likely regressions.
3. Make a short plan and implement incrementally, touching only relevant files.
4. Run focused tests, then available lint/type checks. For frontend changes, run meaningful Playwright checks.
5. Review the diff, inspect generated artifacts, check regressions and security implications, and clean temporary work.
6. Summarize exactly what changed, what was verified, commands/results, and any remaining limitation. Never claim unverified success.
