#!/bin/sh
# Na začátku session upozorní na chybějící pojistky, velký projekt a údržbu.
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

# Vrátí 0, když některý řádek souboru $1 začíná textem $2, případně za odrážkou.
# Zmínka uprostřed věty se nepočítá.
line_starts() {
  [ -f "$1" ] || return 1
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in "$2"*|"- $2"*|"* $2"*) return 0 ;; esac
  done < "$1"
  return 1
}

# Vypínač: řádek "Kit: vypnuto" v CLAUDE.md nebo CLAUDE.local.md této nebo nadřazené složky.
d="$dir"
while [ -n "$d" ]; do
  for f in CLAUDE.md CLAUDE.local.md; do
    if line_starts "$d/$f" 'Kit: vypnuto'; then
      echo 'kit: V této složce je kit vypnutý. Pravidla mezi značkami kit:start a kit:end ani skills kit:* zde sám nepoužívej, platí místní pravidla.'
      exit 0
    fi
  done
  up="${d%[/\\]*}"
  [ "$up" = "$d" ] && break
  d="$up"
done

settings="$dir/.claude/settings.json"
rules="$dir/CLAUDE.md"

missing=
if ! has "$settings" 'Read(.env)' && ! line_starts "$rules" 'Pojistky: odm'; then
  missing=1
  echo 'kit: Tento projekt nemá pojistky v .claude/settings.json. Než v něm začneš cokoli tvořit nebo měnit, použij skill kit:pojistky-projektu. U pouhého dotazu to jen krátce zmiň.'
fi

if line_starts "$rules" 'Velikost: velk' && [ -f "$dir/docs/STAV.md" ]; then
  echo 'kit: Velký projekt. Než začneš pracovat, přečti docs/STAV.md a postupuj podle skillu kit:velky-projekt, část C.'
fi

# Údržba se týká jen projektů s kódem a nehlásí se zároveň s pojistkami.
is_code() {
  for f in package.json composer.json pyproject.toml requirements.txt Cargo.toml go.mod \
           pom.xml build.gradle index.html index.php project.godot CMakeLists.txt; do
    [ -f "$dir/$f" ] && return 0
  done
  for f in "$dir"/*.sln "$dir"/*.csproj "$dir"/*.uproject "$dir"/*.py; do
    [ -f "$f" ] && return 0
  done
  return 1
}

[ -n "$missing" ] && exit 0
is_code || exit 0
line_starts "$rules" 'Kontrola projektu: vypnuto' && exit 0

if ! line_starts "$rules" 'Kontrola projektu:'; then
  echo 'kit: Projekt s kódem ještě neprošel prvním nastavením. Nejdřív dokonči, co uživatel chce, potom jednou nabídni skill kit:udrzba-projektu, část A.'
  exit 0
fi

# Kolik commitů přibylo od poslední změny CLAUDE.md.
if command -v git >/dev/null 2>&1; then
  last=$(git -C "$dir" log -1 --format=%H -- CLAUDE.md 2>/dev/null)
  if [ -n "$last" ]; then
    count=$(git -C "$dir" rev-list --count "$last..HEAD" 2>/dev/null)
    if [ "${count:-0}" -ge 20 ]; then
      echo "kit: Od poslední změny CLAUDE.md přibylo $count commitů. Nejdřív dokonči, co uživatel chce, potom jednou nabídni skill kit:udrzba-projektu, část B."
      exit 0
    fi
  fi

  # Úklid kódu: kolik commitů přibylo od commitu na řádku "Revize:".
  line_starts "$rules" 'Revize: vypnuto' && exit 0
  range=HEAD
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      'Revize: '*|'- Revize: '*)
        rev="${line%"${line##*[0-9a-f]}"}"; rev="${rev##* }"
        case "$rev" in *[!0-9a-f]*|'') ;; ???????*) range="$rev..HEAD" ;; esac ;;
    esac
  done < "$rules"
  count=$(git -C "$dir" rev-list --count "$range" -- 2>/dev/null)
  if [ "${count:-0}" -ge 40 ]; then
    echo "kit: Od poslední revize kódu přibylo $count commitů. Nejdřív dokonči, co uživatel chce, potom jednou nabídni skill kit:udrzba-projektu, část D. Jen navrhuj, nic neměň bez souhlasu."
  fi
fi

exit 0
