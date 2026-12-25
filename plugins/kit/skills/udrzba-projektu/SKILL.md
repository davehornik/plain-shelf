---
name: udrzba-projektu
description: Jednou nastaví projekt s kódem (příkazy v CLAUDE.md, užitečné kontroly a nástroje) a průběžně do CLAUDE.md doplňuje, co se zjistilo. Použij, když na to upozorní kit, po větší práci a na pokyn "uprav CLAUDE.md" nebo "nastav projekt".
---

# Údržba projektu

Část A jednou na začátku, B průběžně, C na vyžádání. Nejdřív dokonči, co uživatel chtěl. Údržbu nabídni až potom, krátce a najednou, a zapisuj po souhlasu.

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
   | Web nebo aplikace s rozhraním | Ovládání prohlížeče, pokud ještě není nainstalované |
   | Generované soubory | Zákaz jejich ručních úprav |
   | Postup, který se opakuje | Vlastní skill v projektu |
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
