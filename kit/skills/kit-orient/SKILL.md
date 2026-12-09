---
name: kit-orient
description: Map an unfamiliar Spring Boot codebase fast - build setup, structure, request flow, data model and tests. Use at the start of a coding exercise or when asked "how is this app built?".
argument-hint: "[feature or area to focus on]"
---

Orient the developer in this codebase. Focus area (optional): $ARGUMENTS

Do this read-only (no edits), quickly, and report concisely:

1. **Build & run**: read `build.gradle(.kts)`, `settings.gradle(.kts)`, `gradle/wrapper/gradle-wrapper.properties`.
   Report Java version, Spring Boot version, key dependencies (web/webmvc, thymeleaf,
   data-jpa, validation, h2, security?), and the exact commands to build, test and run.
2. **Config**: read `src/main/resources/application.properties|yml` (datasource, H2 console,
   port, `data.sql`/`schema.sql`, JPA ddl-auto).
3. **Structure**: list packages under `src/main/java` and what lives in each.
4. **Request flow**: pick one existing page end to end and trace it:
   URL → `@Controller` method → service → repository → `@Entity` → Thymeleaf template
   (`src/main/resources/templates`) → what the model attributes are.
   Draw it as a small ASCII diagram.
5. **Data model**: entities, their fields and relations (`@OneToMany` etc.), seed data.
6. **Tests**: what kinds exist (`@SpringBootTest`, `@WebMvcTest`, `@DataJpaTest`, plain unit),
   run `./gradlew test` once and report pass/fail count.
7. **Conventions** to copy: naming, DTO vs entity in views, validation style, error handling,
   test style.
8. **Where the focus area lives**: files most likely to change, if a focus was given.

End with: "Things worth asking the interviewers" (max 3), only if something is unclear.
Answer in the developer's language; keep it to one screen if possible.
