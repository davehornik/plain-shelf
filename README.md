# plain-shelf

Pravidla a postupy pro tvorbu webů, aplikací a kódu.

## Instalace

```text
/plugin marketplace add davehornik/plain-shelf
/plugin install kit@plain-shelf
```

Potom v nové session jednou spustit `/kit:nastav-pravidla`. Ostatní se použije samo, když se to hodí. Příkazy v tabulce slouží k ručnímu vyvolání.

## Co umí

| Příkaz | K čemu je |
| :- | :- |
| `/kit:nastav-pravidla` | Vloží nebo aktualizuje společná pravidla |
| `/kit:pojistky-projektu` | Nastaví oprávnění, zkontroluje projekt před zveřejněním a projde bezpečnost kódu |
| `/kit:preklad-zadani` | Převede laické zadání na odborné |
| `/kit:vzhled` | Vizuální směr, tvorba rozhraní, styl z předlohy, náhled s posuvníky a kontrola v prohlížeči |
| `/kit:udrzba-projektu` | První nastavení projektu, doplňování `CLAUDE.md`, deník změn a návrhy na úklid kódu |
| `/kit:velky-projekt` | Plán, stav a kontroly pro velký nebo rozrostlý projekt |
| `/kit:najdi-chybu` | Hledání příčiny chyby nebo pomalosti místo zkoušení naslepo |

## Co se děje samo

Na začátku session malý skript zkontroluje, jestli projekt má pojistky a jestli u projektu s kódem není na řadě údržba. Jen upozorní, nic nemění. Pro projekt, kde pojistky nechcete, stačí do jeho `CLAUDE.md` napsat `Pojistky: odmítnuto`. Upozornění na údržbu vypne řádek `Kontrola projektu: vypnuto`, připomínky úklidu kódu řádek `Revize: vypnuto`.

Podle potřeby v projektu vzniknou nebo se doplní `CLAUDE.md`, `.claude/settings.json`, `.gitignore`, `POSTUP.md`, `DESIGN.md`, `HANDOVER.md` a u velkých projektů složka `docs/`.

Pravidla a pojistky snižují riziko, ale nejsou bezpečnostní zámek ani záloha.

Celý kit vypne pro složku i vše pod ní řádek `Kit: vypnuto` v jejím `CLAUDE.md` nebo `CLAUDE.local.md`.

Kontrola v prohlížeči je volitelná a potřebuje Node.js. Do projektu se přidá až po souhlasu.

## Aktualizace

V terminálu, potom otevřít novou session:

```text
claude plugin marketplace update plain-shelf
claude plugin update kit@plain-shelf
```

Když se změnila společná pravidla, znovu spustit `/kit:nastav-pravidla`.

## Odebrání

```text
claude plugin uninstall kit@plain-shelf
```

Potom smazat blok mezi `<!-- kit:start -->` a `<!-- kit:end -->` v `CLAUDE.md`. Soubory vytvořené v projektech zůstanou.

Licence: Apache-2.0
