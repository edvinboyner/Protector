---
name: kit-plan
description: Break a confirmed task into small, verifiable steps that fit a 40-50 minute time box. Use after the task is understood and before writing code.
argument-hint: "[minutes left, optional]"
---

Create an implementation plan for the confirmed task. Time left (minutes, optional): $ARGUMENTS

Rules:
- Read the relevant existing code first so the plan follows existing patterns.
- 4-8 numbered steps, each ~5 minutes, each ending in a **verification** (test passes,
  page renders, endpoint returns X). Mark the minimal "must-have" path vs "nice-to-have".
- Order for fastest working slice: data/model → repository/service with a test →
  controller + template → validation/edge cases → polish.
- For each step list: files to touch, test to add/run, and the Spring concept involved.
- Call out risks (e.g. Spring Boot 4 import changes, schema/data.sql, Thymeleaf binding).
- If time is given and the plan doesn't fit, cut scope explicitly and say what was cut.

Show the plan as a checklist. Do not start coding; ask the developer which step to start,
defaulting to step 1. Keep the plan updated as we go when asked "where are we?".
