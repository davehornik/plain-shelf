---
name: udrzba-projektu
description: Jednou nastaví projekt s kódem (příkazy v CLAUDE.md, užitečné kontroly a nástroje), průběžně do CLAUDE.md doplňuje, co se zjistilo, a navrhuje úklid kódu. Použij, když na to upozorní kit, po větší práci a na pokyn "uprav CLAUDE.md", "nastav projekt" nebo "ukliď kód".
---

# Údržba projektu

Část A jednou na začátku, B a D průběžně, C na vyžádání. Část E popisuje `POSTUP.md`, ten se zapisuje rovnou bez ptaní. Nejdřív dokonči, co uživatel chtěl. Údržbu nabídni až potom, krátce a najednou, a zapisuj po souhlasu.

Pracuj jen se soubory projektu. Globální `~/.claude/CLAUDE.md` neměň. Klíče, hesla ani osobní údaje do těchto souborů nepatří.

## A. První nastavení

Jen pro projekt, kde už je kód. U prázdného počkej, až vznikne první funkční verze.

1. Zjisti jazyk, framework, testy, formátování, databázi a jak se projekt spouští. Příkazy ověř spuštěním, nehádej je.
2. Založ nebo doplň `CLAUDE.md`, ideálně do 40 řádků:
   - **Příkazy:** spuštění, build, testy, jeden test, kontrola kódu
   - **Zvláštnosti:** co z kódu není vidět nebo svádí k chybě
   - **Rozhodnutí:** co se zvolilo a proč, pokud by to příště někdo zpochybnil

   Strukturu složek a věci zřejmé z kódu nepiš.
3. Doporuč nejvýš 3 vylepšení s největším přínosem, u každého důvod a cenu. Když nic nepomůže, řekni to.

   | V projektu je | Zvaž |
   | :- | :- |
   | Formátovač nebo linter | Hook, který ho spustí po úpravě souboru |
   | Typy nebo rychlé testy | Hook, který je zkontroluje před koncem práce |
   | Web nebo aplikace s rozhraním | Ovládání prohlížeče podle `kit:vzhled`, část E, pokud ještě není k dispozici |
   | Generované soubory | Zákaz jejich ručních úprav |
   | Postup, který se opakuje | Vlastní skill v projektu |
   | Větší projekt v PHP, JavaScriptu nebo TypeScriptu | Napojení na jazykový server, aby šlo skákat na definice a hned vidět chyby |
   | Často používaná externí služba | Její příkazová řádka, teprve když nestačí, MCP server |

   Nedoporučuj, co už je nainstalované nebo co řeší `kit`. Nic neinstaluj bez souhlasu.
4. Do `CLAUDE.md` zapiš řádek `Kontrola projektu: RRRR-MM-DD`. Zapiš ho i tehdy, když uživatel doporučení odmítl. Když o upozornění nestojí, zapiš `Kontrola projektu: vypnuto`.

## B. Co jsme se naučili

1. Projdi tuto práci, a když upozornil `kit`, i commity od poslední změny `CLAUDE.md`. Hledej příkaz, který chyběl, past, do které se spadlo, opravu, kterou musel uživatel říct dvakrát, a rozhodnutí, které z kódu není vidět.
2. Vyřaď jednorázové věci, zřejmé věci a obecné rady. Často nezbude nic, pak to řekni jednou větou.
3. Navrhni nejvýš 5 řádků, každý na jednu myšlenku. Zároveň navrhni smazat, co už neplatí.
4. Po souhlasu zapiš a obnov datum na řádku `Kontrola projektu:`.

Osobní věci, které nemají jít do repozitáře, patří do `CLAUDE.local.md`, který je v `.gitignore`.

## C. Kontrola CLAUDE.md

Ověř skutečný stav, ne dojem: příkazy fungují, uvedené soubory existují, pravidla si neodporují mezi sebou ani s globálními, nic se neopakuje a soubor má do 200 řádků. Ukaž seznam změn jako smazat, opravit, doplnit a po souhlasu je proveď. Blok mezi `<!-- kit:start -->` a `<!-- kit:end -->` neměň, spravuje ho `/kit:nastav-pravidla`.

## D. Úklid kódu

Cíl: kód, který se dobře čte a mění, se stejným chováním. Nejdřív jen navrhuj.

1. Vezmi změny od commitu na řádku `Revize:` v `CLAUDE.md` (`git diff --stat <commit>..HEAD`). Když řádek chybí, vezmi nejčastěji měněné soubory. Cizí knihovny, generované soubory a kód, kterého se práce nedotkla, vynech.
2. Hledej:
   - stejnou věc napsanou na více místech
   - mrtvý kód, zapomenuté výpisy a dočasná řešení, která zůstala
   - příliš dlouhé funkce, hluboké zanoření a zavádějící názvy
   - různé způsoby řešení téhož, i ve stylech: barvy a mezery mimo společné hodnoty
   - balíčky, které se nepoužívají nebo nahrazují pár řádků
3. Drž se stylu projektu a jeho jazyka. Čitelnost má přednost před krátkostí. Nerozbíjej užitečné rozdělení jen kvůli menšímu počtu řádků.
4. Navrhni nejvýš 5 úprav podle přínosu: co, kde, proč a jaké je riziko. Když je kód v pořádku, řekni to a nic nevymýšlej.
5. Po souhlasu dělej úpravy po jedné: ověř chování před ní a po ní a každou ulož zvlášť. Kde chybí test, nejdřív ho přidej, nebo úpravu vynech. Nové funkce a opravy chyb do úklidu nemíchej, nalezené chyby jen nahlas.
6. Zapiš do `CLAUDE.md` řádek `Revize: RRRR-MM-DD <commit>` s posledním commitem. Zapiš ho i po odmítnutí. Když o připomínky nestojí, zapiš `Revize: vypnuto`.

## E. Deník změn

`POSTUP.md` v kořeni projektu říká, co se kdy udělalo a proč. Git ukáže řádky, tohle ukáže důvod a věci mimo kód.

**Zapiš** novou funkci, opravu s netriviální příčinou, změnu databáze, nastavení nebo balíčků, rozhodnutí mezi více cestami a všechno, co se dělo mimo repozitář: hosting, doména, administrace, ruční zásah do dat. **Nezapisuj** drobnosti, pokusy, které se zahodily bez poučení, a pouhé čtení.

Nejnovější záznam je nahoře, na jednu věc a den stačí jeden. Řádky, které nejsou potřeba, vynech:

```markdown
## 2026-05-14 · Přihlašování přes e-mail
- Proč: lidé zapomínali hesla.
- Změny: `src/auth/`, nová tabulka `login_tokens`.
- Rozhodnutí: odkaz do e-mailu místo SMS, SMS stojí peníze.
- Mimo kód: na hostingu nastavené odesílání pošty.
- Stav: hotovo, neověřené na ostrém serveru.
```

- Když se stav změní, uprav řádek Stav u posledního záznamu. Starší záznamy jinak neměň.
- Žádná hesla, klíče ani osobní údaje. Když je repozitář veřejný, při prvním založení se zeptej, jestli má soubor být i v něm, nebo v `.gitignore`.
- Na začátku práce čti jen poslední 3 záznamy, zbytek prohledávej podle potřeby. Nad 300 řádků přesuň starší do `docs/postup-RRRR.md`.
- Když projekt už má podobný deník nebo changelog, piš do něj a druhý nezakládej.
