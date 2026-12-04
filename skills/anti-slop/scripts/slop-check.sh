#!/bin/sh
# shellcheck disable=SC2016 # backticks in the patterns are Markdown, not commands
# Lists lines that look like slop, for a person or agent to judge: filler words in
# prose, comments that narrate the code, and leftovers such as debug prints. Each hit
# is a question ("does this line earn its place?"), not a verdict.
#
#   sh slop-check.sh             # lines this branch adds since the base branch
#   sh slop-check.sh --commits   # this branch's commit messages
#   sh slop-check.sh --text F    # a file, or - for stdin (a pull request body)
#
# A project adds its own words in .slop-words at the repository root: one extended
# regex per line, # for comments.
#
# Exits 1 when it found something, 0 when not, 2 on a usage error.

# Words a plain voice does without. Whole words, any case.
prose='comprehensive|robust|seamless(ly)?|leverag(e|es|ed|ing)|utili[sz](e|es|ed|ing)|delv(e|es|ing)|streamlin(e|es|ed|ing)|cutting-edge|state-of-the-art|powerful|elegant(ly)?|effortless(ly)?|enhanc(e|es|ed|ing|ement)|ensur(e|es|ed|ing)|crucial|vital|pivotal|paramount|best practices|under the hood|game-?changer|in order to|a variety of|it is worth noting|it.s worth noting|note that|needless to say|in summary|in conclusion|overall,|furthermore|moreover|additionally|simply|basically|essentially|actually|very|really|properly|various|this (pr|pull request|commit|change) (introduces|adds|implements)|i have|i.ve|let.s|we.ve|happy to|hope this helps|great question'
# Emoji used as decoration.
deco='🚀|✨|🎉|💡|🔥|👉|📝|⚡'
# Comments that say what the next line does instead of why.
narrate='(//|#) *(increment|decrement|set|get|create|return|call|loop (over|through)|iterate|check if|initiali[sz]e|import|define|declare|add|update) (the |a |an )?[a-z_]+( [a-z_]+)?\.?$'
# Leftovers in code: Rust, JavaScript/TypeScript, Python, Go.
leftover='dbg!\(|println!\("debug|eprintln!\("(here|debug|xxx)|todo!\(|unimplemented!\(|console\.(log|debug)\(|debugger;|as any\b|@ts-ignore|eslint-disable|breakpoint\(\)|pdb\.set_trace\(|print\(["'"'"'](debug|here|xxx)|fmt\.Print(ln|f)?\("(debug|here|xxx)|// *(todo|fixme|xxx)( |:|$)|# *(todo|fixme|xxx)( |:|$)'

root=$(git rev-parse --show-toplevel 2>/dev/null) || root=.
if [ -f "$root/.slop-words" ]; then
  extra=$(grep -Ev '^[[:space:]]*(#|$)' "$root/.slop-words" | paste -sd'|' -)
  [ -n "$extra" ] && prose="$prose|$extra"
fi

report() { # file line text kind
  printf '%s:%s: %s: %s\n' "$1" "$2" "$4" "$(printf '%s' "$3" | cut -c1-140)"
}

scan() { # name < lines as "<line>\t<text>"
  while IFS="$(printf '\t')" read -r n text; do
    lower=$(printf '%s' "$text" | tr '[:upper:]' '[:lower:]')
    # Code spans name things (a label, a flag); they are not prose.
    words=$(printf '%s' "$lower" | sed 's/`[^`]*`//g')
    if printf '%s' "$words" | grep -Eq "(^|[^a-z])($prose)([^a-z]|\$)"; then
      found=$(printf '%s' "$words" | grep -Eow "($prose)" | sort -u | paste -sd, - | sed 's/,/, /g')
      report "$1" "$n" "$text" "filler: $found"
    fi
    printf '%s' "$text" | grep -Eq "$deco" && report "$1" "$n" "$text" "emoji"
    case $1 in
    *.md | *.mdx | *.txt | *.rst | -* | commit*) ;;
    *)
      printf '%s' "$lower" | grep -Eq "$narrate" && report "$1" "$n" "$text" "comment says what, not why"
      printf '%s' "$lower" | grep -Eq "$leftover" && report "$1" "$n" "$text" "leftover"
      ;;
    esac
  done
}

# The branch this one will merge into: origin/HEAD, else origin/main or origin/master.
base_ref() {
  for ref in "$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null)" origin/main origin/master; do
    [ -n "$ref" ] && git rev-parse -q --verify "$ref" >/dev/null 2>&1 && {
      echo "$ref"
      return
    }
  done
  echo HEAD
}

# Paths that are generated, vendored or this skill's own word lists.
skip() {
  case $1 in
  */anti-slop/* | anti-slop/* | .slop-words) return 0 ;;
  */dist/* | dist/* | */vendor/* | vendor/* | *.min.js | *.min.css) return 0 ;;
  *Cargo.lock | *package-lock.json | *pnpm-lock.yaml | *yarn.lock | *bun.lock | *bun.lockb | *poetry.lock | *uv.lock | *go.sum) return 0 ;;
  esac
  return 1
}

run() {
  case "${1:-}" in
  --text)
    src=${2:--}
    name=$src
    [ "$src" = - ] && name=-text
    if [ "$src" = - ]; then cat; else cat "$src"; fi | awk '{ printf "%d\t%s\n", NR, $0 }' | scan "$name"
    ;;
  --commits)
    for c in $(git rev-list "$(base_ref)..HEAD"); do
      git log -1 --format=%B "$c" | awk '{ printf "%d\t%s\n", NR, $0 }' | scan "commit $(git rev-parse --short "$c")"
    done
    ;;
  '')
    cd "$root" || return
    base=$(git merge-base "$(base_ref)" HEAD 2>/dev/null) || base=HEAD
    # Added lines only, with their new line numbers.
    git diff -U0 "$base" -- . |
      awk '
        /^\+\+\+ / { file = substr($0, 7); next }
        /^@@/ { split($3, a, ","); n = substr(a[1], 2); next }
        /^\+/ { printf "%s\t%d\t%s\n", file, n, substr($0, 2); n++ }
      ' | while IFS="$(printf '\t')" read -r file n text; do
      skip "$file" && continue
      printf '%s\t%s\n' "$n" "$text" | scan "$file"
    done
    # New files not yet added are all new lines.
    git ls-files --others --exclude-standard | while IFS= read -r file; do
      skip "$file" && continue
      if [ ! -f "$file" ] || [ -L "$file" ]; then continue; fi
      grep -Iq . "$file" 2>/dev/null || continue # binary or empty
      awk '{ printf "%d\t%s\n", NR, $0 }' "$file" | scan "$file"
    done
    ;;
  esac
}

case "${1:-}" in
--text | --commits | '') ;;
*)
  echo "usage: slop-check.sh [--commits | --text FILE|-]" >&2
  exit 2
  ;;
esac

# The scans run in pipelines, so the result is whether they printed anything.
out=$(run "$@")
[ -z "$out" ] && exit 0
printf '%s\n' "$out"
exit 1
