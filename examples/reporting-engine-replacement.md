# Example: Reporting Engine Replacement

## Situation

A legacy reporting screen renders predefined reports through an old report viewer. The product needs a modern reporting workspace with templates, live previews, snapshots, schedules, and Excel output.

## Assessment

Treat the old renderer as a fallback and source of business knowledge, not as the foundation for new work.

## Good First Slice

Build a new workspace shell that separates:

- live reports
- saved views
- snapshots
- runs
- artifacts
- legacy fallback reports

## Risks

- render history may be confused with durable snapshot history
- old report formulas may diverge from new dashboards
- export formats may not have equal operational value
- fallback access may disappear before users have replacements

## Acceptance Criteria

- old reports remain available through a clearly labeled fallback path
- new snapshots are modeled separately from render history
- first-class output format is explicit
- unused legacy reports are retired only after owner review
