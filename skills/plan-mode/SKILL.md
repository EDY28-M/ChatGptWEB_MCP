---
name: plan-mode
description: Design and present a step-by-step implementation plan using update_plan and wait for explicit user approval before modifying any files.
---

# Plan Mode

1. Read only the relevant files (`glob`, `grep`, `read_file`) to verify assumptions before proposing changes.
2. Compare real architectural tradeoffs briefly if there is a meaningful fork.
3. Save the step-by-step plan with `update_plan` (concrete files to touch, edge cases, verification commands).
4. Present the plan to the user and **STOP** — do not call `apply_patch`, `write_file`, or mutating shell commands until the user approves.
