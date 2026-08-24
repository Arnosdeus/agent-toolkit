# Installed Sources

Original toolkit content is licensed under the root [MIT License](LICENSE).
See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for attribution and
upstream licensing boundaries.

## TasteSkill

- Repository requested: `https://github.com/tasteskill/tasteskill`
- Resolved repository: `https://github.com/tasteskill/tasteskill` (its README
  currently references the upstream project as `jeettrench/taste-skill`).
- License: MIT (`sources/tasteskill/LICENSE`).
- Inspected skill names: `design-taste-frontend`, `gpt-taste`, `image-to-code`,
  `redesign-existing-projects`, `high-end-visual-design`, `minimalist-ui`,
  `industrial-brutalist-ui`, `stitch-design-taste`, plus image-only skills.
- Installed: `design-taste-frontend`, `image-to-code`,
  `redesign-existing-projects`.
- Command used:
  `npx skills add https://github.com/tasteskill/tasteskill --skill design-taste-frontend image-to-code redesign-existing-projects --global --agent codex cline --copy --yes`
- Commit inspected: `37c8c376b92ebc02456f7c70776b514fddda88e1`.
- These are portable `SKILL.md` folders; the image-to-code skill is an
  implementation workflow that asks for image generation when available, not
  a Playwright or MCP dependency.

## Vercel Web Interface Guidelines

- Repositories inspected: `https://github.com/vercel-labs/web-interface-guidelines`
  and `https://github.com/vercel-labs/agent-skills`.
- Installed skill: `web-design-guidelines` from `vercel-labs/agent-skills`.
- Command used:
  `npx skills add https://github.com/vercel-labs/agent-skills --skill web-design-guidelines --global --agent codex cline --copy --yes`
- Commit inspected: `dd089a8c752c966dee8bf0f27cb625ba193ffd9e`.
- The official skill fetches the current `command.md` from the Vercel
  guidelines repository for each review. The live source is
  `https://vercel.com/design/guidelines`.

## AwesomeDesign

- Strongest verified match: `https://github.com/VoltAgent/awesome-design-md`.
- README describes it as the curated collection of `DESIGN.md` files for AI
  agents; it contains 73 design-system resources under `design-md/`.
- License: MIT (`sources/awesome-design-md/LICENSE`).
- It contains `DESIGN.md` resources, not an agent `SKILL.md`, and does not
  provide the requested `AwesomeDesign.md` filename. It is therefore cloned as
  a reference library, not exposed as a fabricated skill to Codex/Cline.
- Command used:
  `git clone --depth 1 https://github.com/VoltAgent/awesome-design-md.git sources/awesome-design-md`
- Commit inspected: `8147538b4226ae41e2487a9179e3bcc1f68e8554`.

## Playwright

- Installed as a project-local dependency in `test-project`:
  `@playwright/test` version `1.62.1` (npm lockfile) and Chromium via
  `npx playwright install chromium`.
- The local `playwright` skill is intentionally thin and only explains when and
  how to use the actual CLI.

## Canonical and discovery paths

The official skill store is `%USERPROFILE%\\.agents\\skills`. The toolkit's
`skills/` directory contains source-controlled copies of the selected official
skills, while `playwright`, `task-skill`, and the review skills are local. Codex
and Cline are synchronized to the toolkit paths by directory junctions from
`scripts/sync.ps1`.

`%USERPROFILE%\\.codex\\AGENTS.md` and
`%USERPROFILE%\\Documents\\Cline\\Rules\\agent-toolkit.md` now hard-link to the
canonical `AGENTS.md`; any previous Codex file is retained as a timestamped
backup.
