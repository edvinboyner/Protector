---
name: spring-boot-4
description: Spring Boot 4 / Spring Framework 7 / Java 25 reference - breaking changes vs Boot 3, correct test imports, Thymeleaf form patterns and JPA/H2 tips. Use before writing tests, imports, controllers, templates or config in a Spring Boot 4 app.
---

# Spring Boot 4 quick reference

Prefer what the repository already does. When unsure whether a class exists, check existing
imports or the jars in the Gradle cache rather than guessing. Details: [reference.md](reference.md)

## Biggest Boot 3 → 4 changes
- Modular auto-configuration: features need their own starter/module.
  `spring-boot-starter-web` → `spring-boot-starter-webmvc`; H2 console needs `spring-boot-h2console`;
  test support per technology (e.g. `spring-boot-starter-webmvc-test`, `spring-boot-starter-data-jpa-test`).
- Test annotations moved packages:
  - `org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest`
  - `org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc`
  - `org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest` (module `spring-boot-data-jpa-test`)
- `@MockBean` is removed → `org.springframework.test.context.bean.override.mockito.MockitoBean`
  (`@MockitoSpyBean` for spies).
- `TestRestTemplate` needs `@AutoConfigureTestRestTemplate` + `spring-boot-resttestclient`;
  prefer MockMvc for server-rendered Thymeleaf apps.
- Jackson 3: packages `tools.jackson.*` (annotations still `com.fasterxml.jackson.annotation`),
  `JsonMapper` instead of `ObjectMapper`, exceptions unchecked.
- `@EntityScan` → `org.springframework.boot.persistence.autoconfigure.EntityScan`.
- Null safety: JSpecify (`org.jspecify.annotations.Nullable`, `@NullMarked`).
- Jakarta EE 11 (`jakarta.*`, never `javax.*`), Hibernate 7, JUnit 5/6 Jupiter API.

## Patterns to reuse (see reference.md for code)
- Controller: `@Controller`, constructor injection, `Model`, return template name.
- Form: `@ModelAttribute` + `@Valid` + `BindingResult` (directly after), redirect on success
  (`"redirect:/items"`), re-render form on errors.
- Not found: throw `ResponseStatusException(HttpStatus.NOT_FOUND)`.
- Service: `@Service`, `@Transactional` on writes, `@Transactional(readOnly = true)` on reads.
- Repository: `interface FooRepository extends JpaRepository<Foo, Long>` + derived queries.
