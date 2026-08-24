---
name: accessibility-review
description: Review web interfaces for WCAG-relevant issues, keyboard and screen-reader usability, semantic HTML, focus, forms, motion, and accessible interaction patterns.
---

# Accessibility Review

## Procedure and output

Test keyboard paths, focus order, accessible names, and important states before
reviewing markup. Report `BLOCKER`, `MAJOR`, `MINOR`, or `NOTE` findings with
`file:line — user impact — evidence — fix`; distinguish automated results from
manual screen-reader verification.

Check keyboard navigation, focus visibility and management, semantic HTML,
labels, field errors, ARIA correctness, contrast, accessible names, screen-reader
behavior, reduced motion, target sizes, dialogs, tables, and navigation. Prefer
native semantics over ARIA. Use Playwright and the accessibility tree where
practical, and distinguish observed issues from items requiring assistive-tech
or manual verification.
