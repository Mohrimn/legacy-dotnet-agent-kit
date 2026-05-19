# Migration Slices

Good modernization slices preserve behavior while reducing future change cost.

## Slice Types

- **Source map**: document current flow, rules, and risks before code changes.
- **Service boundary**: move direct UI calls into a small local service without changing contracts.
- **View model extraction**: move row shaping, display labels, and validation state out of code-behind.
- **Async cleanup**: replace one blocking UI path with awaited loading and visible state.
- **Cache hardening**: add explicit completeness tracking or scoped fetches for one high-risk data path.
- **Legacy fallback separation**: keep old renderer or screen available while routing new work through a clean surface.

## Slice Selection

Choose a slice that:

- has a clear user workflow
- has a small file set
- can be reviewed independently
- avoids changing business rules
- has a realistic verification path
- leaves the code easier for the next slice

Avoid a slice that mixes:

- UI redesign plus server behavior changes
- data-layer migration plus permission changes
- performance optimization plus output semantics
- generated client changes plus broad refactors

## Acceptance Criteria

Each slice should state:

- preserved behavior
- changed structure
- affected user flows
- rollback or fallback behavior
- tests or manual verification
- known unverified risk
