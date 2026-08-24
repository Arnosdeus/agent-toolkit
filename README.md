# Agent Toolkit

Version: `0.2.0` ([`VERSION`](VERSION))

Portable, agent-agnostic instructions and workflows for OpenAI Codex, Cline,
and other coding agents. This directory is the canonical source of truth.

## Contents

- `AGENTS.md` — shared operating rules.
- `skills/` — on-demand task skills, with official repository skills exposed by junctions where available.
- `rules/` — focused rule files for frontend, backend, testing, security, and architecture.
- `scripts/` — repeatable installation, synchronization, and verification.
- `test-project/` — disposable validation project; never use it for production work.

## Usage

Run `powershell.exe -File scripts/verify.ps1` to inspect the setup. Run
`powershell.exe -File scripts/sync.ps1` to refresh upstream skills and recreate
agent junctions after changing the canonical files.

TasteSkill and Vercel skills are installed from their official repositories;
see `SOURCES.md`. No ambiguous third-party `AwesomeDesign.md` source was
installed. A backup of the earlier local drafts is retained in the
`skills-local-backup-*` directory for review, not discovery.

## Version control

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

The canonical repository is intended to be hosted at
`https://github.com/Arnosdeus/agent-toolkit`. Machine-specific upstream clones,
dependencies, browser binaries, screenshots, logs, and agent state are ignored.
Run `scripts/verify.ps1` before committing and `scripts/sync.ps1` to refresh
upstream skills while preserving backups of replaced local copies.
