---
name: kit-review
description: Self-review the current changes before demoing - correctness, tests, edge cases, readability and leftovers. Use before telling the interviewers you're done.
---

Review the current work (`git diff` and `git status` if a git repo, otherwise the files
changed in this session) against the task's acceptance criteria.

1. Run `./gradlew test` (full suite). Report pass/fail.
2. Check, and list only real findings, most important first:
   - Each acceptance criterion: met? covered by a test?
   - Edge cases: empty/invalid input, not found (404), duplicates.
   - Validation messages shown in the template; Post/Redirect/Get after form submit.
   - No leftover debug code, `System.out`, commented-out blocks, unused imports, TODOs.
   - Naming and structure consistent with the existing code.
   - Security basics: no raw SQL string concatenation, `th:text` (escaped) not `th:utext`
     for user input.
3. Suggest at most 3 small fixes worth doing in the remaining time, and what to leave
   as "next steps".
4. Give a 30-second demo script: which page to open, what to click, what to show in tests.

Don't apply fixes without the developer's go-ahead.
