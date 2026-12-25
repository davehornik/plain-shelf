---
name: najdi-chybu
description: Najde skutečnou příčinu chyby nebo pomalosti místo zkoušení oprav naslepo. Použij u chyby, jejíž příčina není zřejmá, po dvou nepovedených opravách, když je něco pomalé nebo se má zrychlit, a na pokyn "najdi chybu".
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

## Když je něco pomalé

Nezrychluj podle odhadu.

1. Urči jednu konkrétní věc a cíl, například "seznam se načte do 1 s". Když jde o pocit, ověř, jestli nestačí okamžitá odezva v rozhraní.
2. Změř současný stav aspoň třikrát a zapiš hodnoty i podmínky: data, zařízení, prohlížeč, vývojová nebo ostrá verze.
3. Najdi nejpomalejší část měřením: profiler, síťový panel, výpis dotazů do databáze.
4. Udělej jednu nejmenší změnu, která na ni míří, a ověř, že se nezměnilo chování.
5. Změř znovu za stejných podmínek a ukaž hodnoty před a po. Když to nepomohlo, řekni to a změnu vrať. Skonči, jakmile je cíl splněný.

## Když to nejde

- Po třech vyvrácených domněnkách přestaň. Problém bývá v návrhu nebo ve špatném předpokladu. Popiš uživateli, co je jisté, co ne, a navrhni jinou cestu.
- Když se konverzace točí v kruhu, navrhni novou session a napiš `HANDOVER.md`:
  - **Cíl:** čeho chceme dosáhnout
  - **Stav:** co je změněno, větev a poslední funkční commit
  - **Důležité soubory:** kde se problém odehrává
  - **Nefungovalo:** co se zkusilo a proč to selhalo
  - **Neověřeno:** co je jen domněnka
  - **Další krok:** kde pokračovat
  - **Test:** přesný postup a očekávaný výsledek

  Hesla, klíče ani osobní údaje do něj nepiš.
