---
name: preklad-zadani
description: Přeloží laické, pocitové nebo nadiktované zadání do odborného zadání pro vývoj či design. Použij před větší nebo nejasnou prací na webu, aplikaci, hře či kódu a na pokyn "přelož zadání". Ne pro malé jasné změny.
---

# Překlad zadání

Uživatel popisuje věci laicky, pocitem nebo vlastními slovy a často diktuje. Přelož to do řeči senior vývojáře nebo designéra, aby se podle toho dalo rovnou stavět.

## Postup

1. Přečti celé zadání. Když si odporuje, platí poslední verze. Co uživatel odvolal, ber jako informaci, co nechce.
2. Podívej se do projektu na to, co se dá zjistit z kódu. Na to se neptej.
3. Ukaž výstup v podobě níže a počkej na potvrzení.
4. Po potvrzení stav podle odborného zadání, ne podle původního textu.

## Výstup

- **Chápu to tak:** co uživatel chce a jaký pocit nebo problém za tím je, 1-2 věty
- **Odborné zadání:** konkrétní techniky, chování a hodnoty
- **Termíny:** každý důležitý pojem jednou větou
- **Odhaduji:** co uživatel neřekl a co je domyšlené
- **Hotovo, když:** jak se výsledek ověří

Drž to krátké. Vynech část, která by byla prázdná.

## Pravidla

- Zachovej záměr a nápad. Překládej ho, nenahrazuj ho běžnějším řešením.
- Když jde výraz přeložit více způsoby s různým výsledkem, ukaž 2-3 možnosti a nech uživatele vybrat.
- Vlastní zkratky a výrazy uživatele používej dál ve stejném významu. Když je nějaký nejasný, zeptej se jednou.
- Používej jen termíny, které sedí. Nepřidávej odborná slova na ozdobu.
- Když uživatel napíše "bez překladu", začni rovnou pracovat.

## Příklady

| Uživatel řekne | Odborné zadání |
| :- | :- |
| "tlačítko je líné" | Vysoká perceived latency. Použít optimistic UI: stav změnit hned po kliknutí a při chybě ukládání ho vrátit s hláškou. |
| "skok je nefér, vždyť jsem ho stihl" | Přidat coyote time a jump buffering, výchozí hodnota kolem 100 ms, doladit hraním. |
| "je toho na té stránce moc" | Progressive disclosure: nechat jednu hlavní akci, zbytek skrýt pod rozbalení a posílit vizuální hierarchii. |
