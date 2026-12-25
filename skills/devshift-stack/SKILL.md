---
name: devshift-stack
description: "Use for backend / frontend / mobile / infra work: respect existing patterns, validate with the project's own tooling, keep changes backward compatible."
---

# Stack Skill

## Backend services

- Respect existing dependency-injection / service / repository patterns.
- Validate routing, auth, and config binding.
- Prefer the project's own build and test commands when available.
- Do not change public API contracts without approval.

## Frontend

- Respect the existing router / project structure.
- Watch server/client component boundaries.
- Do not expose private env vars to the client.
- Prefer existing component patterns.
- Run the build via the command matching the lockfile (yarn/npm/pnpm).

## Mobile

- Respect project layers: core, data, domain, presentation.
- Run the static analyzer when available.
- Avoid large state-management changes unless asked.

## Infra

- Do not edit production config without approval.
- CI / container changes must be backward compatible where possible.
- Always list operational commands clearly.
- Separate worker and API concerns carefully.
- Do not assume device IDs, room IDs, or any credentials.
