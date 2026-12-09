---
name: kit-explain
description: Explain code, a diff or a Spring concept in plain language so the developer can present and defend it to interviewers. Use when the developer asks "what does this do?", "why?", or before presenting.
argument-hint: "[file, class, method, concept or 'last change']"
---

Explain: $ARGUMENTS (if empty, explain the most recent change / `git diff`).

Answer in the developer's language, structured as:

1. **In one sentence** - what it does, for a non-specialist.
2. **How it works** - walk through the flow in 3-6 bullets, naming the actual
   classes/methods. Use a tiny ASCII diagram if a request or data flow is involved.
3. **Spring/Java concepts used** - name each and explain in one line
   (e.g. "constructor injection: Spring creates the service and passes it in, which
   makes it easy to test").
4. **Why this way** - the design choice and one realistic alternative with its trade-off.
5. **Likely interviewer questions** (3) with short, honest answers the developer could give.
6. **Memory hook** - one short line to remember it by.

Be accurate; if something is uncertain, say so rather than guessing.
