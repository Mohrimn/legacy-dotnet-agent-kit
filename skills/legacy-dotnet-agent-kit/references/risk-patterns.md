# Risk Patterns

Use this list when auditing a legacy .NET migration.

## Hidden Authority

- UI checks that only shape visibility while server calls enforce real permissions.
- Generic CRUD paths used beside purpose-specific operations.
- Workflow triggers, audit history, notifications, or data-change events hidden inside save paths.
- Stored display values that intentionally preserve historical names, labels, or statuses.

## Data Shape

- Empty or partial selection objects that do not mean "load everything".
- DTOs with nested records that are only partially hydrated.
- Foreign-key properties that silently over-hydrate large object graphs.
- Report rows or view models that recompute values differently from source modules.

## Cache Completeness

- Cache keys warmed by scoped loads and later treated as globally complete.
- Module-local dictionaries that survive shared cache invalidation.
- Invalidation that clears shared data but not derived UI summaries.
- Refresh paths that update one tab but not dependent tabs.

## Async And UI Threading

- `GetAwaiter().GetResult()`, `.Result`, or `.Wait()` from UI paths.
- `Task.Run(async ...)` wrappers that hide exceptions or capture live controls.
- Fire-and-forget calls used for data required on first render.
- Connectivity, logout, or data-change event handlers blocked by server reads.

## Legacy Reporting

- New work built on obsolete report viewers because they still render old reports.
- Render history confused with durable snapshot history.
- Export formats treated as equivalent even when users rely on one format operationally.
- Report formulas duplicated across modules, dashboards, and exports.

## Migration Smells

- A rewrite starts before current behavior is mapped.
- A UI modernization reinterprets process state locally.
- A data-layer migration treats persistence as separate from security, workflow, and history.
- A performance pass changes first-render semantics without an explicit loading state.
