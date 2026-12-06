---
name: code-review
description: Review a local diff, commit range, or GitHub PR for real bugs, contract mismatches, edge cases, and missing tests.
---

# Code Review (`/code-review`)

1. Gather the exact diff using `show_changes` (or `git diff` / `gh pr diff <num>`).
2. Read the surrounding callers and contracts — never judge a diff in isolation.
3. Report only concrete findings with reproduction cases, ranked by severity:
   - **Must fix**: bugs, data loss, broken contracts, race conditions, crashes
   - **Should fix**: risky untested branches, N+1/slow paths, duplication
   - **Nice to have**: small simplifications
4. Include exact `file:line` references and the smallest fix for each finding. Skip pure style nitpicks.
