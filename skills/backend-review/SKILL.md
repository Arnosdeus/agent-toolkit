---
name: backend-review
description: Review backend changes for API design, correctness, resilience, observability, performance, security, and test coverage without assuming a framework.
---

# Backend Review

## Procedure and output

Trace changed requests through validation, authorization, persistence, jobs,
and observability. Report `BLOCKER`, `MAJOR`, `MINOR`, or `NOTE` findings as
`file:line — issue — evidence — remediation`, then list tests and coverage gaps.

Review API boundaries, validation, errors, authentication and authorization,
database access, transactions, concurrency, caching, jobs and queues,
observability, configuration, resilience, performance, security, and tests.
Follow repository conventions and framework-specific guidance when present.
Separate confirmed defects from risks and recommendations; cite evidence and
avoid speculative optimization.
