---
name: performance-review
description: Review measurable frontend and backend performance risks including bundles, rendering, network, caching, images, queries, latency, memory, and polling.
---

# Performance Review

Look for measurable bundle and dependency cost, unnecessary re-renders,
requests, missing caching, image inefficiency, inappropriate lazy loading or
code splitting, slow queries/N+1 patterns, API latency, memory growth, polling,
and loading behavior. Prefer traces, metrics, profiling, query plans, or
reproducible measurements. Do not recommend speculative optimization; state the
measurement needed when evidence is unavailable.
