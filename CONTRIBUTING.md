# Contributing

Contributions should improve correctness, portability, maintainability, or
developer experience without adding skills merely for quantity.

## Skills

Use lowercase kebab-case directory names. A local skill must contain a
non-empty `SKILL.md` with YAML frontmatter:

```yaml
---
name: example-skill
description: Explain what the skill does and when it should activate.
---
```

Keep local skills concise and actionable. Prefer sections for Purpose, When to
Use, Inputs, Workflow, Verification, Constraints, Dependencies, and Source.
Do not rewrite vendored upstream skills; update their source and attribution in
`SOURCES.md` or `THIRD_PARTY_NOTICES.md` instead.

## Validation

Run:

```powershell
powershell.exe -ExecutionPolicy Bypass -File scripts/verify.ps1
powershell.exe -ExecutionPolicy Bypass -File tests/validate-toolkit.ps1
```

Frontend changes must pass the disposable Playwright smoke test. Review the
diff for secrets, generated files, unrelated changes, and machine-specific
paths before opening a pull request.

## Pull requests

Explain the problem, scope, verification commands, source attribution, and
licensing implications. Keep commits focused and do not force-push or rewrite
shared history.
