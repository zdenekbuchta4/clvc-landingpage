# Co mám nyní v kontextu

Stav po kompaktaci konverzace (model claude-sonnet-5-5, datum 2026-12-07). Dříve měl kontext asi 158 k z 400 k tokenů (40 %). Přesné hodnoty po kompaktaci neznám.

## 1. Systémová část
- Systémový prompt Claude Code (desktopová aplikace, záložka Code): pravidla chování, bezpečnostní pravidla pro práci v prohlížeči, pravidla pro odkazy na soubory, task list a wrap-up, spouštění dalších sessions.
- Definice nástrojů: Read, Write, Edit, Glob, Grep, PowerShell, Agent, Workflow, Skill, ToolSearch, Browser pane (`mcp__Claude_Browser__*`), terminál, vizualizace, session/okno/sidebar a další. Část nástrojů je odložená (načtou se přes ToolSearch).
- Seznam typů agentů (claude, Explore, Plan, general-purpose, web-fetch, claude-code-guide, statusline-setup) a seznam dostupných skills (anthropic-skills, design, dataviz, code-review, loop, schedule a další).
- Instrukce MCP serverů (claude-artifacts, claude-in-chrome) a seznam serverů vyžadujících autorizaci (Asana, Atlassian, Figma, Intercom, Linear, Notion, Slack). Žádný z nich jsem nepoužil.
- Paměť: adresář `C:\Users\Student\.claude\projects\C--Users-Student-Desktop-clvc-landingpage\memory\` (pravidla zápisu, formát `MEMORY.md`). Zatím jsem do něj nic nezapsal.
- Prostředí: Windows 11 Pro, PowerShell 5.1, pracovní složka `C:\Users\Student\Desktop\clvc-landingpage`, není to git repozitář, scratchpad `C:\Users\Student\AppData\Local\Temp\claude\s\865756356574\scratchpad`.

## 2. Projektové instrukce (CLAUDE.md → Instrukce.md)
`CLAUDE.md` jen odkazuje na `Instrukce.md` a importuje ho (`@Instrukce.md`). Obsah `Instrukce.md`:
- Projekt: vstupní stránky (landing pages) pro školení ICT Pro ze skoleni-ict.cz. Hotový vzor je `index.html` (kurz CLVC).
- Výstup: jeden samostatný HTML soubor, inline CSS, inline SVG logo, fonty jako base64 `@font-face`, `lang="cs"`, bez JS a externích závislostí.
- Postup pro nové školení: získat data ze stránky kurzu, doplnit termíny, postavit stránku, ověřit v prohlížeči, v závěru říct co je ověřené a co ne.
- Struktura (13 bodů): hlavička, hero, Co se naučíte, Pro koho, Co získáte, osnova v `<details>`, termíny a cena, lektoři, FAQ, závěrečná výzva, **Obchodní podmínky (bod 11, přidán v této session)**, patička, mobilní spodní tlačítko.
- Styl: barvy #381a0c, #563b2c, #ecac00, #fab90f, #f4f3f2, #fff4db, #eceded; hranaté rohy; VAG Rounded CE pro nadpisy, Arial pro text; logo jen na světlém pozadí.
- Pravidla obsahu: fakta přesně, texty vlastními slovy, žádné vymyšlené reference ani čísla, dotace jen opatrně („může být financováno“), odkazy na objednávku s `target="_blank" rel="noopener"`.
- Předávání práce: nic nepublikovat ani neposílat bez pokynu, na konci shrnout hotové, ověřené a co zkontrolovat.
- `AGENTS.md` a `GEMINI.md` na `Instrukce.md` také odkazují.

## 3. Průběh práce v této session
1. Zadání: vytvořit vstupní stránku pro kurz CLPRG1 (Claude Code – autonomní agentní vývoj, MCP integrace). Výsledek: `clprg1/index.html`.
   - Hero: 2 dny 9:00–17:00, 15 800 Kč bez DPH, 20 bloků osnovy.
   - Termíny: 18.–19. 2. 2027 (garantováno), 13.–14. 5. 2027, 5.–6. 8. 2027; Praha, hybridně; 15 800 / 19 118 Kč s DPH.
   - Lektoři: Martin Nuc, Jan Polišenský, Jiří Sviták.
   - Kontakt: Klára Homolková, klara.homolkova@ictpro.cz, +420 775 864 951; obecně skoleni@ictpro.cz, +420 517 546 191.
2. Dotace „Vzdělávání pro firmy“: uživatel odpověděl „Ponechat“, takže zůstává opatrná formulace.
3. Obsah CLAUDE.md přesunut do `Instrukce.md`, z CLAUDE.md, AGENTS.md a GEMINI.md je na něj odkaz.
4. Uživatel chtěl mít na index.html vždy text Obchodních podmínek ICT Pro (11 sekcí). Vzniklo:
   - `obchodni-podminky.md` (doslovný text),
   - `vlozit-podminky.ps1` (UTF-8 s BOM; vloží sekci před patičku a CSS před `</style>`, opakovatelné),
   - sekce vložena do `index.html` i `clprg1/index.html`,
   - pravidlo v `Instrukce.md` (bod 11).
5. Ověření: v Browser pane jsem prošel `clprg1/index.html` (fonty, logo, žádné placeholdery, mobil bez horizontálního posunu, sekce podmínek: 11 bloků, 11 položek obsahu). U `index.html` jen vložení sekce a kódování. Vzhled bloků podmínek jsem očima neprohlédl.
6. Uživatel pustil `/context` a `/compact`, nyní žádá tento soubor.

## 4. Soubory v projektu (znám jejich roli)
| Soubor | Role |
|---|---|
| `index.html` | stránka CLVC + sekce podmínek |
| `clprg1/index.html` | stránka CLPRG1 |
| `Instrukce.md`, `CLAUDE.md`, `AGENTS.md`, `GEMINI.md` | instrukce |
| `obchodni-podminky.md`, `vlozit-podminky.ps1` | podmínky a vkládací skript |
| `prompt_zdenek.txt` | existuje, neotevřel jsem ho |
| scratchpad: `template.html`, `dl\` | dočasné šablony a stažené fonty/SVG |

Obsah souborů samotných (base64 fonty, plný text podmínek) v kontextu nemám, jen shrnutí. Přesné detaily by šlo dohledat v přepisu: `C:\Users\Student\.claude\projects\C--Users-Student-Desktop-clvc-landingpage\581d8a85-20c1-4ad9-922e-73b4d5ceecec.jsonl`.

## 5. Otevřené body
- Nezkontrolováno, kolik termínů je skryto za „Zobrazit všechny termíny“ u CLPRG1.
- Licence fontů VAG Rounded.
- Podmínky jsou ve stránce ve sbalených `<details>` (lze změnit na rozbalené).
- AGENTS.md a GEMINI.md jen odkazují, automatický import funguje jen v Claude Code.
- Nic nebylo publikováno ani odesláno ven.
