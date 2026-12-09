---
name: kit-tdd
description: Implement one behaviour test-first with JUnit 5 - write a failing test, make it pass with the smallest change, then tidy. Use for each plan step that changes behaviour.
argument-hint: "[behaviour to implement]"
---

Behaviour to implement: $ARGUMENTS

1. **Pick the cheapest test that proves it**, matching existing test style:
   - pure logic → plain JUnit 5 unit test (+ Mockito if collaborators)
   - repository query → `@DataJpaTest`
   - controller/view (status, view name, model, redirect, validation errors) → `@WebMvcTest`
     with `MockMvc` (or `MockMvcTester`) and `@MockitoBean` for services
   - full flow → `@SpringBootTest` + `@AutoConfigureMockMvc`
   Check the `spring-boot-4` skill for the correct Boot 4 imports.
2. **Red**: write the test (descriptive name, Given/When/Then comments, AssertJ assertions).
   Run only it: `./gradlew test --tests 'ClassName.methodName'`. Confirm it fails for the
   right reason, and show the failure line.
3. **Green**: smallest production change that makes it pass. Run the test again.
4. **Refactor** only if it clearly helps readability; rerun.
5. Run the related test class(es). Report results.
6. Give a 2-3 line explanation the developer can say out loud: what the test proves and
   why this test type was chosen.

Never weaken an assertion or skip a test to get green.
