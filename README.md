# Pairing-kit för Claude Code (Spring Boot 4)

Ett litet kit som gör Claude Code till en strukturerad parprogrammerare i en
Java/Spring Boot-webbapp. Claude planerar först, jobbar i små verifierade steg,
skriver tester och förklarar kort vad och varför.

## Innehåll

| Fil | Vad den gör |
|---|---|
| `kit/CLAUDE.md` | Arbetsprompten: arbetssätt, stack, skyddsräcken. Installeras som `.claude/rules/pairing-mode.md`. |
| `kit/skills/*/SKILL.md` | Slash-kommandon (se nedan). |
| `kit/skills/spring-boot-4/reference.md` | Kodmallar: controller, Thymeleaf-formulär, JPA, tester med rätt Boot 4-importer. |
| `install.sh` | Kopierar in allt i projektets `.claude/` och håller det utanför `git status`. |

## Hämta och installera på plats

Stå i projektmappen (den med `build.gradle`):

```bash
# Alternativ A: klona och installera
git clone https://github.com/edvinboyner/Protector ~/kit
bash ~/kit/install.sh .

# Alternativ B: en rad, utan git
curl -fsSL https://raw.githubusercontent.com/edvinboyner/Protector/main/install.sh | bash

# Starta sedan Claude Code i projektmappen
claude
```

Om du inte får köra skript: be Claude Code själv
`Read https://raw.githubusercontent.com/edvinboyner/Protector/main/kit/CLAUDE.md and follow it for this session.`

Ta bort efteråt: `bash ~/kit/install.sh --uninstall .`

Kitet ändrar inte projektets egen `CLAUDE.md` eller `.gitignore`.

## Kommandon

| Kommando | När |
|---|---|
| `/kit-orient [område]` | Först: kartlägg bygget, strukturen, ett request-flöde och testerna. |
| `/kit-understand <uppgiftstext>` | Klistra in uppgiften: mål, acceptanskriterier, kantfall, öppna frågor. |
| `/kit-plan [minuter kvar]` | 4–8 små steg som var och en går att verifiera. |
| `/kit-tdd <beteende>` | Ett steg testdrivet: rött test, minsta ändring, grönt. |
| `/kit-explain [kod/koncept]` | Förklaring av kod eller koncept, designval och fallgropar. |
| `/kit-debug <fel>` | Systematisk felsökning av Gradle/Spring/Thymeleaf-fel. |
| `/kit-review` | Granskning av ändringarna innan en uppgift är klar. |
| `/kit-wrapup` | Teknisk sammanfattning: vad som byggdes, designval, tester, nästa steg. |

Skriv `/kit-` i Claude Code så ser du alla. `spring-boot-4` laddas automatiskt när Claude skriver Spring-kod.

## Typiskt arbetsflöde

1. `/kit-orient` för att förstå kodbasen.
2. `/kit-understand` med uppgiftstexten.
3. `/kit-plan` för en stegplan.
4. Ett steg i taget med `/kit-tdd`, `/kit-explain` när något är oklart, `/kit-debug` vid fel.
5. `/kit-review` och sedan `/kit-wrapup`.
