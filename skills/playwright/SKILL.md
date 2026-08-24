---
name: playwright
description: Use Playwright for browser testing, responsive verification, screenshots, console and network checks, forms, navigation, and important user flows.
---

# Playwright

Use the project's existing Playwright setup when present. Start the application
with its documented command, wait for its actual readiness signal, and use
headless Chromium unless a headed run is needed for diagnosis.

Cover meaningful flows: navigation and deep links, keyboard access, forms and
validation, loading/empty/error states, authentication boundaries, and responsive
viewports. Capture screenshots at stable points. Listen for page console errors,
uncaught exceptions, failed requests, and unexpected redirects. Prefer stable
roles, labels, and user-visible text over brittle selectors. Clean up test data,
avoid secrets, and report browser/version and known limitations.

Typical commands: `npx playwright test`, `npx playwright test --headed`, and
`npx playwright install chromium`. Do not install unnecessary browsers.
