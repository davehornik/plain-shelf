---
name: pojistky-projektu
description: Nastaví a zkontroluje pojistky v projektu (.claude/settings.json, .env, .gitignore). Použij na začátku projektu bez pojistek, před prvním pushem, nasazením nebo zveřejněním a na pokyn "zkontroluj pojistky".
---

# Pojistky projektu

Podle situace použij část A (začátek projektu) nebo B (před zveřejněním). Obsah souborů `.env` nikdy nevypisuj.

## A. Začátek projektu

1. Zkontroluj `.claude/settings.json`. Pokud v něm pravidla níže jsou, řekni to jednou větou a skonči.
2. Když chybí, důrazně doporuč jejich přidání a jednou větou vysvětli proč: pokyny v `CLAUDE.md` jsou jen doporučení, oprávnění vynucuje Claude Code.
3. Zeptej se, jestli projekt půjde ven (GitHub včetně soukromého repozitáře, hosting, FTP), nebo zůstane jen lokálně. Když uživatel neví, ber to jako ven.
4. Po souhlasu vytvoř nebo doplň `.claude/settings.json`. Existující nastavení zachovej, jen přidej chybějící pravidla.
5. Do `.gitignore` přidej `.env`, `.env.*` a výjimku `!.env.example`.
6. Do projektového `CLAUDE.md` zapiš `Pojistky: ven`, `Pojistky: lokální` nebo `Pojistky: odmítnuto`. Po odmítnutí se znovu neptej, dokud nepřijde zveřejnění.
7. Ověř, že je JSON platný, a navrhni test: do `.env` vložit vymyšlený klíč a požádat o jeho přečtení. Varianta ven má odmítnout, lokální se má zeptat.

### Varianta ven

```json
{
  "permissions": {
    "ask": [
      "Bash(git push *)", "Bash(git reset --hard *)", "Bash(git clean *)",
      "Bash(rm -r*)", "Bash(rm -f*)",
      "PowerShell(git push *)", "PowerShell(git reset --hard *)", "PowerShell(git clean *)",
      "PowerShell(Remove-Item *)"
    ],
    "deny": [
      "Read(.env)", "Read(.env.local)", "Read(.env.development)",
      "Read(.env.staging)", "Read(.env.production)"
    ]
  }
}
```

### Varianta lokální

Stejná, jen v `deny` nech pouze `Read(.env.production)` a do `ask` přidej `Read(.env)`, `Edit(.env)`, `Read(.env.local)` a `Edit(.env.local)`.

### Podle použitých nástrojů

Do `ask` doplň mazací, resetovací a nasazovací příkazy nástrojů, které projekt skutečně používá, například `Bash(npx prisma migrate reset *)`, `Bash(docker compose down *)` nebo nasazovací příkaz hostingu. Na Windows přidej i podobu s `PowerShell(...)`.

## B. Před zveřejněním

Zkontroluj a oznam výsledek každého bodu:

1. V `.claude/settings.json` je varianta ven. Když není, nabídni přepnutí.
2. `.env` je v `.gitignore` a není v žádném commitu. Ověř to jen přes názvy souborů, například `git log --all --name-only --format= -- .env ".env.*"`. Soubor `.env.example` je v pořádku.
3. V kódu ani ve frontendu nejsou klíče a hesla. Při nálezu uveď jen soubor a řádek, ne hodnotu.
4. Klíče, které se už objevily v konverzaci nebo jsou v historii, vypiš podle názvu k novému vygenerování. Smazání z kódu nestačí, protože zůstávají v historii.
5. Projdi projekt jako útočník. Každý nález dolož souborem a řádkem a seřaď je podle závažnosti:
   - Oprávnění se kontrolují na serveru, ne jen skrytím v rozhraní. Uživatel se nedostane k datům jiného uživatele.
   - Vstupy se ověřují na serveru. Databáze ani úložiště nejsou veřejně přístupné, u Supabase a Firebase zkontroluj pravidla každé tabulky.
   - Všechny balíčky existují, jsou udržované a je to opravdu ten zamýšlený, ne podobný název.
   - Placené služby a formuláře mají limit požadavků.
6. Pokud má projekt databázi nebo nahrané soubory: existuje záloha mimo ně a obnova se aspoň jednou vyzkoušela. Zkušební a ostrá verze mají oddělená data i klíče.

Nálezy nejdřív ukaž, opravuj až po souhlasu.

Dokud některý bod nesedí, nezveřejňuj. Napiš, co chybí a jak to opravit.

## Meze

- Pravidla hlídají obvyklý tvar příkazu. Stejná věc zapsaná jinak nebo ve skriptu může projít, proto nenahrazují Git ani zálohy databáze.
- Pojistky neodstraňuj ani neoslabuj bez výslovného pokynu uživatele.
