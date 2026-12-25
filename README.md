# plain-shelf

```text
/plugin marketplace add davehornik/plain-shelf
/plugin install kit@plain-shelf
```

Potom v nové session jednou spustit `/kit:nastav-pravidla`.

| Příkaz | K čemu je |
| :- | :- |
| `/kit:nastav-pravidla` | Vloží nebo aktualizuje společná pravidla |
| `/kit:pojistky-projektu` | Nastaví oprávnění, zkontroluje projekt před zveřejněním a projde bezpečnost kódu |
| `/kit:preklad-zadani` | Převede laické zadání na odborné |
| `/kit:vzhled` | Vizuální směr, tvorba rozhraní, styl z předlohy, náhled s posuvníky a kontrola v prohlížeči |
| `/kit:udrzba-projektu` | První nastavení projektu, doplňování `CLAUDE.md`, deník změn a návrhy na úklid kódu |
| `/kit:velky-projekt` | Plán, stav a kontroly pro velký nebo rozrostlý projekt |
| `/kit:najdi-chybu` | Hledání příčiny chyby nebo pomalosti místo zkoušení naslepo |

Na začátku session malý skript zkontroluje, jestli projekt má pojistky a jestli u projektu s kódem není na řadě údržba. Jen upozorní, nic nemění. Pro projekt, kde pojistky nechcete, stačí do jeho `CLAUDE.md` napsat `Pojistky: odmítnuto`. Upozornění na údržbu vypne řádek `Kontrola projektu: vypnuto`, připomínky úklidu kódu řádek `Revize: vypnuto`.

Celý kit vypne pro složku i vše pod ní řádek `Kit: vypnuto` v jejím `CLAUDE.md` nebo `CLAUDE.local.md`.

Aktualizace: `/plugin marketplace update plain-shelf`. Po změně pravidel znovu spustit `/kit:nastav-pravidla`.

Kontrola v prohlížeči je volitelná a potřebuje Node.js. Do projektu se přidá až po souhlasu.

Licence: Apache-2.0
