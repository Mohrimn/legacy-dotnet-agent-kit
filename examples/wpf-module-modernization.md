# Example: WPF Module Modernization

## Situation

A WPF module loads a grid, opens an edit dialog, validates rows, and saves through direct server calls from code-behind. The UI also computes summary labels and controls button state.

## Good First Slice

Extract a module-local service and row view models without changing the server contract.

## Source Map

- grid loading stays on the same server call
- row projection moves from code-behind into a view model factory
- edit validation moves into a small validation helper
- save orchestration still calls the same purpose-specific server operation
- permission decisions remain server-owned

## Risks

- UI state may be mistaken for permission truth
- sync server calls may block the dispatcher
- partially hydrated child records may be required for display labels
- validation messages may be duplicated in the dialog and save path

## Acceptance Criteria

- existing create, edit, delete, search, and export behavior is unchanged
- grid and dialog show the same values as before
- first load and reload still populate required display data
- runtime validation is reported separately from static source validation
