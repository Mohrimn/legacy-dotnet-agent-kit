# Example: Cache And Selection Risk

## Situation

A page appears empty after migration even though records exist. Another page works after a full reload. The code uses a shared cache and a selection object to shape DTO hydration.

## Assessment

The bug may be in data retrieval rather than presentation.

## Investigation

- trace the binding or displayed value
- inspect the server call and selection shape
- confirm whether an empty selection means no scalar fields, default fields, or all fields
- check whether a previous scoped cache load warmed the same key
- verify whether later callers treat partial cached data as complete

## Good First Slice

Make the data path explicit for the affected workflow:

- request the fields required for display
- fetch missing scoped data by id when cache completeness is unknown
- preserve first-render behavior with a loading state if data is intentionally async

## Acceptance Criteria

- cold load works
- load after another module warmed partial cache works
- selected row details populate without a full reload
- no whole-grid fallback query is introduced for a single-record detail view
