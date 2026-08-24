---
name: frontend-review
description: Review frontend changes for architecture, responsive behavior, accessibility, visual quality, states, performance, and unnecessary complexity.
---

# Frontend Review

## Procedure and output

Inspect changed components, states, routes, and design tokens; run focused
checks and Playwright where practical. Report `BLOCKER`, `MAJOR`, `MINOR`, or
`NOTE` findings as `file:line — issue — evidence — fix`, followed by checks run
and explicit unknowns.

Inspect component boundaries, state management, browser compatibility,
responsiveness, semantic HTML, accessibility, design-system adherence, loading,
error and empty states, forms, navigation, hierarchy, typography, spacing,
interaction states, duplication, and unnecessary dependencies. Cross-reference
the project's design system, TasteSkill, and `web-design-guidelines`. Use
Playwright for meaningful UI flows and report file/line evidence plus concrete
fixes. Do not redesign unrelated surfaces.
