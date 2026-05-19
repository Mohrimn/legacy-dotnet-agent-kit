# Intake

Use this pass before planning or implementation.

## Discover

- Local instructions: agent files, contribution guides, coding standards.
- Build reality: target frameworks, SDK requirements, unavailable local tools, generated code, private feeds.
- Current state: open changes, recent migration notes, failing tests, known regressions.
- User goal: bug fix, modernization slice, rewrite plan, performance pass, documentation, or assessment.
- Ownership boundaries: UI, services, server calls, domain logic, persistence, cache, workflow, reporting, integrations.

## Questions To Answer From Source

- Which screen, endpoint, job, or workflow owns the behavior?
- Which server-side or database-side rules are authoritative?
- Which data shape is required for the displayed behavior?
- Which existing tests or manual flows protect the behavior?
- What cannot be verified locally?

## Ask The User Only When Needed

Ask only for product intent or tradeoffs that source cannot answer, such as:

- whether behavior should change or be preserved
- which persona or workflow matters most
- whether to prioritize runtime compatibility, UX cleanup, performance, or rewrite readiness
- whether a legacy fallback path must stay visible during migration
