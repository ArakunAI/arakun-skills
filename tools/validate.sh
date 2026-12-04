#!/bin/sh
# Checks every skill in skills/: frontmatter, name matches folder, description
# shape, links to other skills, scripts parse, and the anti-slop pass on the text.
#
#   sh tools/validate.sh
#
# Exits 1 on the first kind of problem it finds, after listing all of them.
root=$(cd "$(dirname "$0")/.." && pwd) || exit 1
cd "$root" || exit 1
fail=0
err() { printf 'error: %s\n' "$1"; fail=1; }

names=$(for d in skills/*/; do basename "$d"; done)
[ -n "$names" ] || { err "no skills in skills/"; exit 1; }

for name in $names; do
  f="skills/$name/SKILL.md"
  [ -f "$f" ] || { err "$f is missing"; continue; }
  [ "$(head -1 "$f")" = "---" ] || { err "$f: no frontmatter"; continue; }
  fm=$(awk 'NR==1{next} /^---$/{exit} {print}' "$f")
  fname=$(printf '%s\n' "$fm" | sed -n 's/^name: *//p')
  desc=$(printf '%s\n' "$fm" | sed -n 's/^description: *//p')
  [ "$fname" = "$name" ] || err "$f: name '$fname' differs from folder '$name'"
  printf '%s' "$name" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$' || err "$f: name must be lowercase with hyphens"
  [ -n "$desc" ] || err "$f: no description"
  case $desc in "Use when"*) ;; *) err "$f: description should start with 'Use when'";; esac
  case $desc in *" #"* | *": "*) err "$f: description has ' #' or ': ', which YAML misreads; reword or quote it";; esac
  [ "${#desc}" -le 1024 ] || err "$f: description is over 1024 characters"
  lines=$(wc -l < "$f")
  [ "$lines" -le 250 ] || err "$f: $lines lines; move detail to a reference file"
  # Arakun-only leftovers that would mislead in another repository.
  if grep -nE 'arakun dev|ArakunHQ/arakun"|coderlabs|--features extras|\bt!\(|docs/superpowers|LEFTHOOK_EXCLUDE' "$f"; then
    err "$f: Arakun-specific text"
  fi
  # Every `skill-name` that names a folder... and every "the `x` skill" must exist.
  for ref in $(grep -oE 'the `[a-z0-9-]+` skill' "$f" | sed 's/.*`\(.*\)`.*/\1/' | sort -u); do
    [ -d "skills/$ref" ] || err "$f: refers to missing skill '$ref'"
  done
  for s in skills/"$name"/scripts/*.sh; do
    [ -f "$s" ] || continue
    sh -n "$s" || err "$s does not parse"
    command -v shellcheck >/dev/null 2>&1 && { shellcheck -S warning "$s" || err "$s: shellcheck"; }
  done
done

# The plugin manifests must be valid JSON.
for j in .claude-plugin/*.json; do
  python3 -c 'import json,sys; json.load(open(sys.argv[1]))' "$j" 2>/dev/null || err "$j is not valid JSON"
done

# The anti-slop pass on every skill but anti-slop itself, which lists the words.
slop=skills/anti-slop/scripts/slop-check.sh
if [ -f "$slop" ]; then
  for name in $names; do
    [ "$name" = anti-slop ] && continue
    sh "$slop" --text "skills/$name/SKILL.md" || :
  done > /tmp/validate-slop.$$
  if [ -s /tmp/validate-slop.$$ ]; then
    echo "anti-slop hits (judge each; keep a word only on purpose):"
    cat /tmp/validate-slop.$$
  fi
  rm -f /tmp/validate-slop.$$
fi

[ "$fail" = 0 ] && echo "$(echo "$names" | wc -l | tr -d ' ') skills are fine."
exit "$fail"
