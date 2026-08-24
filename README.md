# Agent Toolkit

Version: `0.2.0` ([`VERSION`](VERSION))

Portable, agent-agnostic instructions and workflows for OpenAI Codex, Cline,
and other coding agents. This directory is the canonical source of truth.

Agent-toolkit provides reusable skills, shared engineering rules, frontend
quality guidance, image-to-code workflows, Playwright testing, and focused
security/code reviews without making one coding agent the source of truth.

![CI](https://github.com/Arnosdeus/agent-toolkit/actions/workflows/validate.yml/badge.svg)
![Version](https://img.shields.io/badge/version-0.2.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## Contents

- `AGENTS.md` — shared operating rules.
- `skills/` — on-demand task skills, with official repository skills exposed by junctions where available.
- `rules/` — focused rule files for frontend, backend, testing, security, and architecture.
- `scripts/` — repeatable installation, synchronization, and verification.
- `test-project/` — disposable validation project; never use it for production work.

## Usage

### Quick start

```text
Clone → install dependencies → sync skills → configure Codex/Cline → verify
```

From the repository root on Windows:

```powershell
powershell.exe -ExecutionPolicy Bypass -File scripts/install.ps1
```

Projects keep their own project-specific `AGENTS.md`; the global toolkit is
not copied into every project.

Run `powershell.exe -ExecutionPolicy Bypass -File scripts/verify.ps1` to inspect
the setup. Run `powershell.exe -ExecutionPolicy Bypass -File scripts/sync.ps1` to refresh upstream skills and recreate
agent junctions after changing the canonical files.

TasteSkill and Vercel skills are installed from their official repositories;
see `SOURCES.md`. No ambiguous third-party `AwesomeDesign.md` source was
installed. A backup of the earlier local drafts is retained in the
`skills-local-backup-*` directory for review, not discovery.

## Version control

The canonical repository is hosted at
`https://github.com/Arnosdeus/agent-toolkit`. Machine-specific upstream clones,
dependencies, browser binaries, screenshots, logs, and agent state are ignored.
Review `git diff` and run verification before committing.

## Review workflow

Use only the relevant review skills for a task: security, frontend, backend,
accessibility, performance, dependency, and Git review. They require evidence,
avoid speculative claims, and complement the implementation skills.

## CI

GitHub Actions runs `scripts/verify.ps1 -Ci` on pushes to `main` and pull
requests. It checks structure, skills, Markdown, PowerShell syntax, secret-like
content, and forbidden generated or machine-specific files.

## Versioning

`VERSION` is a simple semantic toolkit version. Increment it when the shared
toolkit's capabilities or compatibility contract changes; keep the update in
the same commit as its documentation.

## Agent integrations

Codex discovers the toolkit through `%USERPROFILE%\\.codex\\skills` and its global
`AGENTS.md`. Cline discovers the same skill directories through
`%USERPROFILE%\\.cline\\skills` and the global Cline rule. `sync.ps1` creates the
links without replacing unrelated configuration. Claude Code and other agents
can consume the portable `SKILL.md` and `AGENTS.md` files where their discovery
conventions support them.

## Open-source documentation

See [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md),
[CHANGELOG.md](CHANGELOG.md), [LICENSE](LICENSE), and
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
