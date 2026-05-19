# Agent Handoff

Use this when ending a migration slice or assessment.

## Durable Notes

Record:

- current goal
- touched area
- behavior preserved
- decisions made
- tests run
- validation gaps
- remaining risks
- recommended next slice

## Feedback Log Entry Shape

```md
## Session YYYY-MM-DD (Short Title)

Tags: `legacy-dotnet`, `migration`
Status: confirmed

### Symptom Or Goal

### Source Findings

### Change Or Plan

### Verification

### Prevention / Follow-up

### Open Risks
```

## Agent-to-Agent Prompt

```text
Continue from the last migration slice. First read the local agent instructions and feedback log. Then inspect the touched files and verify the previous assumptions before changing behavior. Preserve existing user-visible behavior unless the user explicitly asks otherwise.
```
