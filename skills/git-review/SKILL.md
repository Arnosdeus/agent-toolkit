---
name: git-review
description: Review a repository diff for accidental changes, secrets, generated files, dependency and migration impact, tests, documentation, and scope before completion.
---

# Git Review

## Procedure and output

Review status, staged and unstaged diffs, tracked paths, and the final commit
boundary. Report `BLOCKER`, `MAJOR`, `MINOR`, or `NOTE` findings as
`path — issue — evidence — action`, then state whether the tree is safe to commit.

Inspect status, staged and unstaged diffs, changed files, ignored files, and
history relevant to the task. Check for secrets, generated output, unrelated
changes, dependency or lockfile changes, migrations, tests, and documentation.
Never reset work, force-push, rewrite history, or delete unrelated changes
unless explicitly instructed. Report any remaining uncertainty.
