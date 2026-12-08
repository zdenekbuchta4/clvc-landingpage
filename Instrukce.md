# Vstupní stránky pro školení ICT Pro

Projekt tvoří marketingové vstupní stránky (landing pages), které zvou potenciální účastníky na školení z https://www.skoleni-ict.cz. První hotová stránka: `index.html` (kurz CLVC – Claude AI, vibe coding a tvorba aplikací bez programování). Další školení se dělají stejným postupem.

## Výstup

- Jeden samostatný soubor HTML (jednostránkový), bez externích závislostí a bez build kroku.
- CSS je vložené v `<style>`, logo je inline SVG, fonty jsou vložené jako base64 `@font-face`.
- Jazyk stránky: čeština (`<html lang="cs">`). Odpovědi uživateli také česky.
- Pro každé školení vlastní soubor nebo složka, např. `clvc/index.html`. Hotový vzor je `index.html`, nový kurz z něj vycházej.

## Postup pro nové školení

1. **Získej data ze stránky kurzu.** Zadaný odkaz načti (agent `web-fetch`) a vyjmi: přesný název, kód, anotaci, délku, cenu bez DPH i s DPH, formu (prezenčně/online/hybridně), místa konání, všechny zobrazené termíny včetně odkazů na objednávku, cílovou skupinu, předpoklady, celou osnovu, co účastník získá, lektory (jména a odkazy na profily), kontakt na kurz.
2. **Doplň termíny.** Stránka kurzu zobrazuje jen část termínů (tlačítko „Zobrazit všechny termíny“). Zkontroluj, zda existují další, a nebo na to uživatele upozorni.
3. **Postav stránku** podle struktury níže, s vlastními formulacemi (viz Pravidla obsahu).
4. **Ověř v prohlížeči** (Browser pane): fonty se načetly (`document.fonts`), logo se zobrazuje, žádné nahrazující `{{placeholdery}}`, mobilní i desktopové zobrazení.
5. V závěru uživateli řekni, co je ověřené a co ne, a na co si dát pozor (chybějící termíny, licence fontu, dotace).

## Struktura stránky

1. Hlavička: bílá, žlutý spodní proužek 3 px, logo ICT Pro vlevo, telefon kontaktní osoby vpravo.
2. Hero (tmavě hnědé pozadí): odznak s termíny a místy, H1 s hlavním příslibem, podtitul, tlačítka „Vybrat termín“ a „Prohlédnout osnovu“, tři klíčová čísla (délka, cena bez DPH, hlavní benefit), vpravo ukázková karta.
3. Co se naučíte: 6 karet s přínosy.
4. Pro koho je kurz + předpoklady.
5. Co získáte: 4 výstupy (tmavá sekce). Licence a certifikát jen pokud je zdroj uvádí.
6. Osnova: rozklikávací bloky (`<details>`) s úplnou osnovou.
7. Termíny a cena: řádek na termín (datum, město, forma, cena bez/s DPH, tlačítko „Objednat“ s odkazem na objednávku), místa konání, odkaz na privátní školení na míru.
8. Lektoři: jména a odkazy na profily (bez fotek, iniciály v kruhu).
9. Časté otázky.
10. Závěrečná výzva na žlutém pozadí s kontaktem na kurz.
11. Obchodní podmínky: povinná sekce na každé stránce, těsně před patičkou. Text je v `obchodni-podminky.md` (přenášej ho doslova, neupravuj) a do stránky se vkládá skriptem `vlozit-podminky.ps1` (např. `.\vlozit-podminky.ps1 clprg1\index.html`). Skript je opakovatelný, sekci při dalším spuštění nahradí.
12. Patička: logo, organizátor, kód kurzu, obecný kontakt.
13. Na mobilu (šířka do 900 px) pevné spodní tlačítko „Vybrat termín · od X Kč“.

## Vizuální styl (převzat z skoleni-ict.cz)

Barvy:
- hnědá `#381a0c` (text, tmavé sekce), tmavší hnědá `#563b2c` (karty na tmavém)
- žlutá `#ecac00`, jasnější žlutá `#fab90f` (tlačítka, akcenty)
- krémová `#f4f3f2` (pozadí), světle žlutá `#fff4db`, linky `#eceded`
- Nepoužívej fialovou, modrou ani přechody.

Fonty:
- Nadpisy, tlačítka, štítky: VAG Rounded CE (`vag-black`, `vag-bold`), nadpisy velkými písmeny.
- Běžný text: Arial, Helvetica, sans-serif. `vag-light` se nepoužívá, nevkládej ho.

Tvary: hranaté rohy (border-radius 0) u tlačítek a karet, žluté levé nebo spodní okraje jako akcent. Kulaté jsou jen ikony, číslice v osnově a avatary.

Logo: inline SVG z `https://www.skoleni-ict.cz/css/design/ictpro-logotype.svg` (hnědé `#3f1b00` a žluté `#fbba00`). Je určené na světlé pozadí, proto je v bílé hlavičce a v krémové patičce, nikdy ne na tmavém.

Zdrojové soubory (stejné pro všechna školení), základ `https://www.skoleni-ict.cz/`:
- `fonts/vag-rounded-ce-black.woff2`
- `fonts/vag-rounded-ce-bold.woff2`
- `css/design/ictpro-logotype.svg`

Postup vložení: stáhni soubory do nové prázdné složky mimo projekt (např. scratchpad), zakóduj fonty do base64 a vlož je do `@font-face` s `font-display:swap`, SVG vlož inline (odstraň `<title>` a `id`/`data-name`, přidej `aria-hidden="true"`). V šabloně používej zástupné značky `/*FONTS*/` a `{{LOGO}}` a nahraď je skriptem v PowerShellu. Stažené soubory mají jen dočasné umístění, při dalším školení je stáhni znovu.

## Pravidla obsahu

- Fakta (názvy, kódy, termíny, ceny, adresy, kontakty, odkazy) přenášej přesně. Nic nevymýšlej.
- Anotaci, osnovu a texty formuluj vlastními slovy, nekopíruj doslova ze zdroje.
- Neuváděj reference, hodnocení ani citace účastníků, pokud je neposkytl uživatel. Stejně tak žádná fiktivní čísla, fotky ani ocenění.
- Hodnoty odvozené (např. „2 × 8 hodin“) označ jako odvozené nebo je vynech.
- Zmínku o dotaci („Vzdělávání pro firmy“) uváděj opatrně („může být financováno“) a upozorni na ni uživatele, ať potvrdí, že ji chce v kampani.
- Odkazy na objednávku mají `target="_blank" rel="noopener"`. UTM parametry přidej jen na žádost.
- Tón: věcný, praktický, příslib výsledku („odnesete si publikovaný web“), ne marketingové superlativy.

## Technické zásady

- Sémantické HTML, kontrast textu dostatečný (hnědá na krémové/bílé, hnědá na žluté), `:focus-visible`, `prefers-reduced-motion`.
- Responzivní layout (breakpointy 900 px a 520 px), rozklikávací bloky bez JavaScriptu.
- Žádné skripty ani sledování. Pokud by je uživatel chtěl (analytika, formulář), zeptej se na detaily.
- Stránka běží lokálně i z `file://`, nesmí záviset na síti (kromě odkazů).

## Předávání práce

- Neposílej nic ven a nepublikuj bez výslovného pokynu uživatele.
- Na konci vždy stručně uveď: co je hotové, co jsi ověřil v prohlížeči a co ne, co má uživatel zkontrolovat.
