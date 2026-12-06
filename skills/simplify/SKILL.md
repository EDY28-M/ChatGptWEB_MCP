---
name: simplify
description: Simplify code by removing dead code, duplication, and unnecessary abstractions while preserving behavior and keeping tests green.
---

# Simplify (`/simplify`)

1. Identify dead code, unused dependencies/exports, redundant wrappers, and duplicated logic in the target scope (grep all callers before deleting anything).
2. Apply the smallest refactor that reduces complexity without changing public behavior or weakening validation/error handling.
3. Run the project's build/typecheck/tests (`exec_command`) after every change and verify nothing broke.
