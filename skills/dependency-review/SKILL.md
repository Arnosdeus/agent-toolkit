---
name: dependency-review
description: Review dependency changes and manifests for necessity, vulnerabilities, compatibility, duplication, lockfile consistency, licensing, and transitive risk.
---

# Dependency Review

## Procedure and output

Compare manifests and lockfiles, inspect usage, and check advisories and
licenses where available. Report `BLOCKER`, `MAJOR`, `MINOR`, or `NOTE` findings
with package/version evidence and remediation; never silently edit dependencies.

Inspect manifests and lockfiles for outdated, unused, duplicate, incompatible,
or vulnerable packages; lockfile consistency; licensing concerns where
detectable; and transitive risk. Do not upgrade automatically unless requested.
Verify package provenance and explain the impact of each recommendation.
