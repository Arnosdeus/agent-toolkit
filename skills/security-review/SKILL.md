---
name: security-review
description: Review application changes for evidence-based security vulnerabilities and hardening opportunities across authentication, authorization, input handling, APIs, dependencies, and data protection.
---

# Security Review

## Procedure and output

Inspect trust boundaries, data flow, configuration, tests, and deployment
assumptions before judging a finding. Report `CRITICAL`, `HIGH`, `MEDIUM`,
`LOW`, or `INFORMATIONAL` findings as `file:line — evidence — impact — fix`.
Mark unverified items as recommendations and never invent exploitability.

Inspect trust boundaries, data flow, configuration, tests, and deployment
assumptions before judging a finding. Review authentication, authorization/RBAC,
sessions, secrets, validation, output encoding, SSRF, CSRF, XSS, SQL/NoSQL and
command injection, path traversal, unsafe deserialization, uploads,
cryptography, logging, sensitive-data exposure, API security, headers, rate
limits, privilege escalation, and dependency vulnerabilities.

Classify every result as **confirmed vulnerability**, **likely vulnerability**,
**hardening recommendation**, or **false positive**. Include file/line evidence,
impact, exploit preconditions, and a practical remediation. Do not infer a
vulnerability without evidence; state what could not be verified.
