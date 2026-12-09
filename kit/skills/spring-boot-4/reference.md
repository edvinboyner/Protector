# Spring Boot 4 code patterns (Java 25, Thymeleaf, JPA, H2, JUnit 5)

Adapt names to the repository. These are templates, not requirements.

## Entity + repository
```java
@Entity
public class Item {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    protected Item() { }                       // JPA needs a no-arg constructor
    public Item(String name) { this.name = name; }
    // getters/setters ...
}

public interface ItemRepository extends JpaRepository<Item, Long> {
    List<Item> findByNameContainingIgnoreCase(String query);   // derived query
    boolean existsByNameIgnoreCase(String name);
}
```

## Service
```java
@Service
public class ItemService {
    private final ItemRepository repository;
    public ItemService(ItemRepository repository) { this.repository = repository; }

    @Transactional(readOnly = true)
    public Item get(long id) {
        return repository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Item not found"));
    }

    @Transactional
    public Item create(ItemForm form) { return repository.save(new Item(form.name().trim())); }
}
```

## Form object (record) with Bean Validation
```java
public record ItemForm(@NotBlank @Size(max = 100) String name) { }
```
(Requires `spring-boot-starter-validation`. If records don't bind well with the
existing setup, use a class with getters/setters.)

## Controller (Post/Redirect/Get)
```java
@Controller
@RequestMapping("/items")
public class ItemController {
    private final ItemService service;
    public ItemController(ItemService service) { this.service = service; }

    @GetMapping
    public String list(Model model) {
        model.addAttribute("items", service.findAll());
        return "items/list";                       // templates/items/list.html
    }

    @GetMapping("/new")
    public String newForm(Model model) {
        model.addAttribute("itemForm", new ItemForm(""));
        return "items/form";
    }

    @PostMapping
    public String create(@Valid @ModelAttribute("itemForm") ItemForm form,
                         BindingResult result,              // must follow the @Valid param
                         RedirectAttributes redirect) {
        if (result.hasErrors()) return "items/form";
        service.create(form);
        redirect.addFlashAttribute("message", "Item created");
        return "redirect:/items";
    }
}
```

## Thymeleaf
```html
<!DOCTYPE html>
<html xmlns:th="http://www.thymeleaf.org">
<body>
<p th:if="${message}" th:text="${message}"></p>

<table>
  <tr th:each="item : ${items}">
    <td th:text="${item.name}">name</td>
    <td><a th:href="@{/items/{id}(id=${item.id})}">Show</a></td>
  </tr>
  <tr th:if="${#lists.isEmpty(items)}"><td>No items yet</td></tr>
</table>

<form th:action="@{/items}" th:object="${itemForm}" method="post">
  <input type="text" th:field="*{name}">
  <span th:if="${#fields.hasErrors('name')}" th:errors="*{name}"></span>
  <button type="submit">Save</button>
</form>
</body>
</html>
```
Other helpers: `th:unless`, `th:classappend`, `th:selected`, `${#temporals.format(date,'yyyy-MM-dd')}`,
fragments with `th:fragment` / `th:replace="~{fragments :: header}"`.

## Tests
```java
// Controller slice
@WebMvcTest(ItemController.class)    // org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest
class ItemControllerTest {
    @Autowired MockMvc mvc;
    @MockitoBean ItemService service;  // org.springframework.test.context.bean.override.mockito.MockitoBean

    @Test
    void createWithBlankNameShowsFormAgain() throws Exception {
        mvc.perform(post("/items").param("name", ""))
           .andExpect(status().isOk())
           .andExpect(view().name("items/form"))
           .andExpect(model().attributeHasFieldErrors("itemForm", "name"));
        verifyNoInteractions(service);
    }

    @Test
    void createRedirectsToList() throws Exception {
        mvc.perform(post("/items").param("name", "Desk"))
           .andExpect(status().is3xxRedirection())
           .andExpect(redirectedUrl("/items"));
    }
}

// Repository slice (H2)
@DataJpaTest   // org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest
class ItemRepositoryTest {
    @Autowired ItemRepository repository;

    @Test
    void findsByPartialName() {
        repository.save(new Item("Standing desk"));
        assertThat(repository.findByNameContainingIgnoreCase("desk")).hasSize(1);
    }
}

// Full stack
@SpringBootTest
@AutoConfigureMockMvc   // org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc
class ItemFlowTest { @Autowired MockMvc mvc; /* ... */ }
```
Static imports: `MockMvcRequestBuilders.*`, `MockMvcResultMatchers.*`,
`org.assertj.core.api.Assertions.assertThat`, `org.mockito.Mockito.*`.
If CSRF (Spring Security) is on, add `.with(csrf())` from `SecurityMockMvcRequestPostProcessors`.

## H2 / JPA config
```properties
spring.datasource.url=jdbc:h2:mem:testdb
spring.jpa.hibernate.ddl-auto=create-drop
spring.jpa.show-sql=true
spring.h2.console.enabled=true          # also needs spring-boot-h2console in Boot 4
spring.jpa.defer-datasource-initialization=true   # run data.sql after Hibernate creates tables
```
Column names: `camelCase` fields become `snake_case` columns.
Lazy relations accessed in a Thymeleaf view after the transaction → `LazyInitializationException`:
fetch what the view needs in the service (`@EntityGraph` or a join fetch query) or map to a DTO.

## Java 25 niceties (use only if the codebase does)
records, `var`, switch expressions/pattern matching, text blocks, `List.of`, `Stream.toList()`,
sequenced collections (`getFirst()`, `getLast()`).
