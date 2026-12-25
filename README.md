# plain-shelf

```text
/plugin marketplace add davehornik/plain-shelf
/plugin install kit@plain-shelf
```

Potom v nové session jednou spustit `/kit:nastav-pravidla`.

| Příkaz | K čemu je |
| :- | :- |
| `/kit:nastav-pravidla` | Vloží nebo aktualizuje společná pravidla |
| `/kit:pojistky-projektu` | Nastaví oprávnění a zkontroluje projekt před zveřejněním |
| `/kit:preklad-zadani` | Převede laické zadání na odborné |
| `/kit:vzhled` | Vizuální směr, styl z předlohy a kontrola hotového vzhledu |
| `/kit:velky-projekt` | Plán, stav a kontroly pro velký nebo rozrostlý projekt |
| `/kit:najdi-chybu` | Hledání příčiny místo zkoušení naslepo |

Na začátku session malý skript zkontroluje, jestli projekt má pojistky, a případně na to upozorní. Nic nemění. Pro projekt, kde pojistky nechcete, stačí do jeho `CLAUDE.md` napsat `Pojistky: odmítnuto`.

Aktualizace: `/plugin marketplace update plain-shelf`. Po změně pravidel znovu spustit `/kit:nastav-pravidla`.
