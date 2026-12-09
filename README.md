# Pairing-kit för Claude Code (Spring Boot 4)

Ett litet kit som gör Claude Code till en strukturerad parprogrammerare under en
tidsbegränsad kodövning i en Java/Spring Boot-webbapp. Claude planerar först, jobbar i
små verifierade steg, skriver tester och förklarar varje val så att du kan redogöra för det.

## Innehåll

| Fil | Vad den gör |
|---|---|
| `kit/CLAUDE.md` | Arbetsprompten: arbetssätt, stack, skyddsräcken. Installeras som `.claude/rules/pairing-mode.md`. |
| `kit/skills/*/SKILL.md` | Slash-kommandon (se nedan). |
| `kit/skills/spring-boot-4/reference.md` | Kodmallar: controller, Thymeleaf-formulär, JPA, tester med rätt Boot 4-importer. |
| `install.sh` | Kopierar in allt i projektets `.claude/` och håller det utanför `git status`. |

## Hämta och installera på plats

Stå i projektmappen du fått (den med `build.gradle`):

```bash
# Alternativ A: klona och installera
git clone https://github.com/edvinboyner/claude-pairing-kit ~/kit
bash ~/kit/install.sh .

# Alternativ B: en rad, utan git
curl -fsSL https://raw.githubusercontent.com/edvinboyner/claude-pairing-kit/main/install.sh | bash

# Starta sedan Claude Code i projektmappen
claude
```

Om du inte får köra skript: be Claude Code själv
`Read https://raw.githubusercontent.com/edvinboyner/claude-pairing-kit/main/kit/CLAUDE.md and follow it for this session.`

Ta bort efteråt: `bash ~/kit/install.sh --uninstall .`

Kitet ändrar inte projektets egen `CLAUDE.md` eller `.gitignore`. Säg gärna öppet till
intervjuarna att du har förberett en arbetsprompt, och visa den om de vill.

## Kommandon

| Kommando | När |
|---|---|
| `/kit-orient [område]` | Först: kartlägg bygget, strukturen, ett request-flöde och testerna. |
| `/kit-understand <uppgiftstext>` | Klistra in uppgiften: mål, acceptanskriterier, kantfall, frågor att ställa. |
| `/kit-plan [minuter kvar]` | 4–8 små steg som var och en går att verifiera. |
| `/kit-tdd <beteende>` | Ett steg testdrivet: rött test, minsta ändring, grönt. |
| `/kit-explain [kod/koncept]` | Förklaring du kan säga högt + troliga följdfrågor. |
| `/kit-debug <fel>` | Systematisk felsökning av Gradle/Spring/Thymeleaf-fel. |
| `/kit-review` | Självgranskning och demo-manus innan du säger att du är klar. |
| `/kit-wrapup` | Sammanfattning inför samtalet efter övningen. |

Skriv `/kit-` i Claude Code så ser du alla. `spring-boot-4` laddas automatiskt när Claude skriver Spring-kod.

## Spelplan för 45 minuter

1. **0–3 min**: installera kitet, starta `claude`, kör `/kit-orient`.
2. **3–8 min**: läs uppgiften högt, kör `/kit-understand`, ställ frågorna till intervjuarna.
3. **8–10 min**: `/kit-plan 35`. Bekräfta planen högt.
4. **10–38 min**: ett steg i taget med `/kit-tdd`. Läs varje diff innan du går vidare. `/kit-explain` när något är oklart.
5. **38–43 min**: `/kit-review`, fixa max 1–2 saker.
6. **43–45 min**: `/kit-wrapup` och demo.

Tänk högt hela tiden. Intervjuarna bedömer hur du löser problem, inte hur mycket kod som kommer ut.
