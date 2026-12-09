---
name: kit-debug
description: Systematically diagnose a failing build, test, startup error or wrong page in a Spring Boot/Gradle/Thymeleaf app. Use when something fails or behaves unexpectedly.
argument-hint: "[error message or symptom]"
---

Symptom: $ARGUMENTS

1. **Reproduce** with the narrowest command (single test, `./gradlew compileJava`,
   `./gradlew bootRun`) and capture the real output.
2. **Locate the root error**: for Spring stack traces, find the deepest `Caused by:`.
   For Gradle, the first compiler error. For tests, the assertion message and the
   `build/reports/tests` output. Quote the key line.
3. **Classify and check the usual suspects**:
   - Compile: wrong import (Spring Boot 4 moved many test/autoconfigure packages, Jackson is
     now `tools.jackson`), missing dependency, Java version.
   - Startup: `NoSuchBeanDefinitionException` (missing `@Service`/`@Repository`, wrong package
     outside the `@SpringBootApplication` package), `UnsatisfiedDependencyException`,
     schema/`data.sql` errors, port 8080 in use.
   - JPA/H2: table/column naming (camelCase → snake_case), `ddl-auto`, lazy loading outside
     a transaction, missing no-arg constructor on entity.
   - Thymeleaf: `TemplateInputException` (template name/path, typo in `${...}`,
     `th:object`/`th:field` needs a model attribute with that name), whitelabel 404/500.
   - Validation: `@Valid` + `BindingResult` must be the parameter right after the object.
   - `@WebMvcTest`: missing `@MockitoBean` for a collaborator.
4. **Hypothesis → one change → rerun.** State the hypothesis in one sentence first.
5. When fixed, explain the cause in 1-2 lines the developer can repeat.

Don't change unrelated code or versions while debugging.
