---
name: velky-projekt
description: Zavede plán, průběžný stav a kontroly pro velký projekt, nebo na ně převede projekt, který vyrostl z malého. Použij u práce na víc dní či celků, při návratu do takového projektu a na pokyn "projekt se rozrostl".
---

# Velký projekt

Cíl: aby se v projektu dalo pokračovat po týdnech, v nové session a bez opakovaného vysvětlování. Papírování drž na minimu.

Vyber část: A nový velký projekt, B projekt, který vyrostl, C běžná práce a návrat.

## Soubory

| Soubor | Obsah | Limit |
| :- | :- | :- |
| `docs/ZADANI.md` | Pro koho to je, co to umí, co je mimo rozsah, důležitá rozhodnutí a proč | 1-2 strany |
| `docs/PLAN.md` | Etapy a jejich úkoly, u každé "Hotovo, když" | Podrobně jen aktuální etapa |
| `docs/STAV.md` | Co funguje, na čem se dělá, co je rozbité, další krok | 40 řádků |

`STAV.md` přepisuj, nepřipisuj na konec. Historie patří do `POSTUP.md` podle `kit:udrzba-projektu`, část E. Klíče a hesla do těchto souborů nepatří.

## A. Nový velký projekt

1. Zjisti, co uživatel chce a proč. Fakta si najdi sám, ptej se jen na rozhodnutí, která mění výsledek. Polož najednou otázky, které na sobě nezávisejí, nejvýš 4, očísluj je a u každé napiš doporučenou odpověď, aby stačilo odpovědět "ano". Další kolo postav na odpovědích. Skonči, až nezůstane nic potichu domyšleného.
2. Ukaž 2-3 možné cesty s výhodami a cenou, jednu doporuč. Po výběru napiš `ZADANI.md` a nech ho schválit.
3. Rozděl práci na etapy. Každá musí skončit něčím, co jde spustit a vyzkoušet. První je nejmenší funkční verze od začátku do konce.
4. Rozepiš úkoly první etapy: co se změní, kde a jak se to ověří. Další etapy nech v bodech, stejně se změní.
5. Založ `STAV.md` a do projektového `CLAUDE.md` přidej řádek `Velikost: velký, začni v docs/STAV.md` a příkazy pro spuštění a testy.

## B. Projekt vyrostl z malého

Nepřepisuj ho od začátku a neměň chování, dokud není co ho hlídá.

1. Ulož současný funkční stav do commitu.
2. Projdi projekt a popiš uživateli do jedné strany: z čeho se skládá, co drží pohromadě a co je křehké.
3. Z toho, co už existuje, sepiš `ZADANI.md` a `STAV.md`. Co nejde poznat z kódu, na to se zeptej.
4. Najdi 3-5 nejdůležitějších funkcí, jejichž rozbití by bolelo nejvíc, a přidej jim testy.
5. Navrhni nejvýš 3 úpravy struktury s největším přínosem. Dělej je po jedné, každou zvlášť ověřenou a uloženou. Zbytek uklízej průběžně tam, kde se zrovna pracuje.
6. Pokud projekt nově jde ven nebo má uživatele, použij skill `kit:pojistky-projektu`.

## C. Běžná práce a návrat

1. Začni přečtením `STAV.md` a aktuální etapy. Ověř `git status` a že projekt jde spustit. Když stav neodpovídá skutečnosti, oprav ho.
2. Pracuj po jednom úkolu: změna, ověření, commit.
3. Testy piš napřed u logiky, dat, přihlašování, plateb a oprav chyb. U vzhledu stačí screenshot, u pokusů je nepiš.
4. Na konci etapy spusť všechny testy a nech změny zkontrolovat jedním novým subagentem, který jen čte. Dej mu `ZADANI.md` a rozdíl v Gitu. Má hlásit jen chybějící požadavky a skutečné chyby, ne styl. Potom nabídni bezpečnostní kontrolu podle `kit:pojistky-projektu`, část C.
5. Před koncem session aktualizuj `STAV.md`, aby mohl pokračovat někdo, kdo tuhle konverzaci neviděl.

Mezi úkoly schválené etapy se neptej, jestli pokračovat. Zastav se u mazání, zveřejnění, útraty, změny rozsahu a na konci etapy.
