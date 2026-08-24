# Agent Toolkit

Portable, agent-agnostic instructions and workflows for OpenAI Codex, Cline,
and other coding agents. This directory is the canonical source of truth.

## Contents

- `AGENTS.md` — shared operating rules.
- `skills/` — on-demand task skills, with official repository skills exposed by junctions where available.
- `rules/` — focused rule files for frontend, backend, testing, security, and architecture.
- `scripts/` — repeatable installation, synchronization, and verification.
- `test-project/` — disposable validation project; never use it for production work.

## Usage

Run `pwsh -File scripts/verify.ps1` to inspect the setup. Run
`pwsh -File scripts/sync.ps1` after changing the canonical files. The scripts
create directory junctions where supported and preserve existing agent files.

TasteSkill and Vercel skills are installed from their official repositories;
see `SOURCES.md`. No ambiguous third-party `AwesomeDesign.md` source was
installed. A backup of the earlier local drafts is retained in the
`skills-local-backup-*` directory for review, not discovery.

## Version control

The canonical repository is intended to be hosted at
`https://github.com/Arnosdeus/agent-toolkit`. Machine-specific upstream clones,
dependencies, browser binaries, screenshots, logs, and agent state are ignored.
Run `scripts/verify.ps1` before committing and `scripts/sync.ps1` to refresh
upstream skills while preserving backups of replaced local copies.
