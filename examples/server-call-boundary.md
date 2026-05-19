# Example: Server-Call Boundary

## Situation

A subsystem exposes both generic record operations and purpose-specific server calls. The UI uses generic reads for lists, but saves and state transitions go through specialized calls.

## Assessment

Do not replace the server layer as if it were only data access. It may also own:

- permission checks
- ownership and data-scope filters
- workflow triggers
- audit history
- notifications
- cache invalidation
- data-change events

## Good First Slice

Create a client-side service boundary that names the domain operations clearly while still delegating to the existing server calls.

## Risks

- moving checks into the client weakens security
- replacing purpose-specific calls with generic CRUD skips side effects
- changing selection shape can remove fields that old UI code expects

## Acceptance Criteria

- all state transitions still use existing purpose-specific calls
- generic reads remain read-only unless explicitly approved
- server-side permission failures still surface correctly
- tests or source checks confirm no direct UI save path bypasses the service
