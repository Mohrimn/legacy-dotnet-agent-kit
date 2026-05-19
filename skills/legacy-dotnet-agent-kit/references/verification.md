# Verification

Legacy migrations often happen in incomplete environments. Be explicit about confidence.

## Preferred Checks

- Unit and integration tests for touched behavior.
- Build of the touched solution or project.
- UI smoke test for the affected workflow.
- Regression test for the original bug or migration risk.
- Database or migration validation when schema changes are involved.

## Static Checks When Runtime Tools Are Missing

- Search call sites with `rg`.
- Check project references and target frameworks.
- Parse changed XML/XAML where possible.
- Check syntax with available compilers or IDE tooling.
- Inspect generated client/server contract paths.
- Verify line endings and whitespace if the repo is sensitive to them.
- Confirm no private data, credentials, or internal names leaked into public artifacts.

## Handoff Language

Use precise confidence wording:

- "Built and tests passed" only when that actually happened.
- "Static source validation only" when no build was run.
- "Runtime behavior still needs validation" when UI/database/server execution was unavailable.
- "Assumption" for product choices not proven from source.

## Minimum Final Report

- What changed.
- What was verified.
- What could not be verified.
- What risk remains.
- The next best follow-up.
