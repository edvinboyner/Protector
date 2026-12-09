---
name: kit-understand
description: Turn a task description into a precise shared understanding - restated goal, acceptance criteria, edge cases and questions to ask. Use right after receiving the coding task, before planning.
argument-hint: "[paste the task text]"
---

The task (pasted by the developer, or described earlier in the conversation):

$ARGUMENTS

Produce, in the developer's language, short and scannable:

1. **Goal in one sentence** (user value, not implementation).
2. **What I think is in scope** (bullets) and **explicitly out of scope** (bullets).
3. **Acceptance criteria** as Given/When/Then, max 6. These become our tests.
4. **Edge cases & validation**: empty input, duplicates, not found, invalid numbers/dates,
   very long text, concurrent edits - only the ones relevant here.
5. **Assumptions** I'm making where the text is ambiguous.
6. **Questions to ask the interviewers** (max 3, the ones that change the solution).
   Phrase them so the developer can read them out loud.
7. **Where this probably lands in the code** (if the codebase has been explored).

Do not write or change code. End by asking the developer to confirm or correct, then
suggest running `/kit-plan`.
