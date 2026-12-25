---
name: najdi-chybu
description: Najde skutečnou příčinu chyby místo zkoušení oprav naslepo. Použij u chyby, jejíž příčina není zřejmá, po dvou nepovedených opravách a na pokyn "najdi chybu".
---

# Najdi chybu

Dokud neznáš příčinu, nic neopravuj. U zřejmého překlepu tento postup přeskoč.

1. **Zopakuj ji.** Najdi nejkratší postup, který chybu spolehlivě vyvolá. Když to nejde, přidej výpisy a řekni, co ještě potřebuješ vědět.
2. **Přečti, co říká.** Celou hlášku, první chybu v řadě, ne poslední. Hodnoty klíčů do výpisů nedávej.
3. **Zúž místo.** Zjisti, kde jsou data ještě v pořádku a kde už ne. Podívej se, co se změnilo od poslední funkční verze, případně použij `git bisect`.
4. **Porovnej.** Najdi v projektu podobnou věc, která funguje, a vypiš rozdíly.
5. **Napiš domněnku.** "Příčina je X, protože Y." Ověř ji jednou malou zkouškou. Když nesedí, zkoušku vrať zpět a vytvoř novou domněnku.
6. **Oprav příčinu, ne projev.** Nejdřív test nebo postup, který selže, potom jedna oprava, potom ověření, že se nerozbilo nic okolo.
7. **Shrň** ve 2-3 větách, co chybu způsobilo a jak se jí příště vyhnout.

## Když to nejde

- Po třech vyvrácených domněnkách přestaň. Problém bývá v návrhu nebo ve špatném předpokladu. Popiš uživateli, co je jisté, co ne, a navrhni jinou cestu.
- Když se konverzace točí v kruhu, navrhni novou session a napiš `HANDOVER.md`:
  - **Cíl:** čeho chceme dosáhnout
  - **Stav:** co je změněno, větev a poslední funkční commit
  - **Nefungovalo:** co se zkusilo a proč to selhalo
  - **Další krok:** kde pokračovat
  - **Test:** přesný postup a očekávaný výsledek
