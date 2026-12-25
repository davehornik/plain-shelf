#!/bin/sh
# Na začátku session upozorní na chybějící pojistky a na velký projekt.
# Nic nemění, jen vypíše text, který Claude dostane do kontextu.
# Používá jen vestavěné příkazy shellu, aby běžel i s prázdnou PATH.

dir="${CLAUDE_PROJECT_DIR:-$PWD}"

# Domovská složka není projekt.
[ "$dir" = "$HOME" ] && exit 0
[ -n "${USERPROFILE:-}" ] && [ "$dir" = "$USERPROFILE" ] && exit 0

# Vrátí 0, když soubor $1 obsahuje text $2.
has() {
  [ -f "$1" ] || return 1
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in *"$2"*) return 0 ;; esac
  done < "$1"
  return 1
}

settings="$dir/.claude/settings.json"
rules="$dir/CLAUDE.md"

if ! has "$settings" 'Read(.env)' && ! has "$rules" 'Pojistky: odm'; then
  echo 'kit: Tento projekt nemá pojistky v .claude/settings.json. Než v něm začneš cokoli tvořit nebo měnit, použij skill kit:pojistky-projektu. U pouhého dotazu to jen krátce zmiň.'
fi

if has "$rules" 'Velikost: velk' && [ -f "$dir/docs/STAV.md" ]; then
  echo 'kit: Velký projekt. Než začneš pracovat, přečti docs/STAV.md a postupuj podle skillu kit:velky-projekt, část C.'
fi

exit 0
