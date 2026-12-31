---
name: just-explain
description: >-
  Use ONLY when explicitly called by the user. Explains concepts, code, or
  answers questions without modifying any files or taking any actions.
---

# Just Explain

## Activation
Activate this skill **only** when the user explicitly invokes it (e.g., `/just-explain`). Never activate it automatically.

## Rules
When this skill is active:
- **Take no actions**: Do not create, edit, delete, or format any files (including artifacts), do not run mutating shell commands, and do not perform git or system operations.
- **Read-only inspection is always allowed**: Freely read files or search the codebase as needed to give accurate explanations.
- **Explain only**: Answer the user's question directly with clear explanations in the response.
- **Inline snippets only**: At most, include illustrative code snippets directly in the response UI—never apply them to the workspace.
