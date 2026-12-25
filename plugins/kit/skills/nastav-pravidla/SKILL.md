---
name: nastav-pravidla
description: Vloží nebo aktualizuje společná pravidla v CLAUDE.md uživatele nebo projektu. Spouští jen uživatel.
disable-model-invocation: true
---

# Nastavení pravidel

Text pravidel je v [references/pravidla.md](references/pravidla.md). Vkládej ho beze změn.

1. Zeptej se, kam pravidla patří: do všech projektů (`~/.claude/CLAUDE.md`), nebo jen do tohoto (`CLAUDE.md` v kořeni projektu).
2. Přečti cílový soubor, pokud existuje. Hledej značky `<!-- kit:start -->` a `<!-- kit:end -->`.
   - **Značky tam jsou:** nahraď jen text mezi nimi. Pokud ho uživatel ručně upravil, ukaž rozdíly a zeptej se.
   - **Značky chybí:** přidej pravidla na konec i se značkami. Podobná nebo odporující pravidla ve zbytku souboru vypiš a zeptej se, co s nimi.
3. Před zápisem ukaž, co se změní, a počkej na souhlas. Z existujícího souboru udělej kopii `CLAUDE.md.bak`.
4. Text mimo značky nikdy neměň bez souhlasu.
5. Po zápisu řekni, kam se zapsalo, kolik má soubor řádků a že pravidla platí od nové session. Nad 200 řádků doporuč zkrácení.

## Kontrola účtu

Po zápisu jednou zkontroluj ochranu před nečekaným účtem:

1. Zjisti, jestli je nastavená proměnná `ANTHROPIC_API_KEY`. Zjišťuj jen ano nebo ne, hodnotu nikdy nevypisuj. Když je nastavená, vysvětli, že Claude Code může účtovat přes API místo předplatného, a nabídni návod na odstranění.
2. Připomeň, že na claude.ai v Settings > Usage jde vypnout usage credits nebo nastavit měsíční limit.
