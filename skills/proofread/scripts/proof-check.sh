#!/bin/sh
# shellcheck disable=SC2016,SC1112 # backticks are Markdown and curly quotes are searched for, in awk
# Lists mechanical problems in prose, for a person or agent to judge: repeated
# words, dashes, three dots, double spaces, space before punctuation, exclamation
# marks, unbalanced brackets, leftover placeholders, long sentences, Title Case
# headings, mixed quotes, and misspellings when aspell or hunspell is installed.
# Code blocks and inline code are skipped.
#
#   sh proof-check.sh draft.md [more.md ...]   # files, or - for stdin
#   sh proof-check.sh --links draft.md         # also request every URL (needs curl)
#   sh proof-check.sh --lang en_GB draft.md    # spelling dictionary (default en_US)
#
# Words the spelling check should accept go in .proof-words at the repository
# root, one per line.
#
# Exits 1 when it found something, 0 when not, 2 on a usage error.

usage() {
  echo "usage: proof-check.sh [--links] [--lang LANG] FILE... (- for stdin)" >&2
  exit 2
}

links=0
lang=${PROOF_LANG:-en_US}
while [ $# -gt 0 ]; do
  case $1 in
  --links) links=1 ;;
  --lang)
    [ $# -ge 2 ] || usage
    lang=$2
    shift
    ;;
  --) shift && break ;;
  -h | --help) usage ;;
  -?*) usage ;;
  *) break ;;
  esac
  shift
done
[ $# -gt 0 ] || usage

root=$(git rev-parse --show-toplevel 2>/dev/null) || root=.
tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT

speller=''
if command -v aspell >/dev/null 2>&1; then
  speller="aspell list --lang=$lang"
elif command -v hunspell >/dev/null 2>&1; then
  speller="hunspell -l -d $lang"
fi

# Prints the text with code blocks blanked and inline code replaced, keeping line
# numbers, so every check below sees only prose.
prose() {
  awk '
    NR == 1 && /^---[[:space:]]*$/ { front = 1; print ""; next }
    front { if ($0 ~ /^---[[:space:]]*$/) front = 0; print ""; next }
    /^[[:space:]]*(```|~~~)/ { fence = !fence; print ""; next }
    fence { print ""; next }
    /^(    |\t)/ && prev == "" { print ""; next }
    { prev = $0; gsub(/`[^`]*`/, "§"); print }
  ' "$1"
}

check() { # name file
  prose "$2" | awk -v file="$1" '
    function hit(n, kind, text) {
      if (text == "") printf "%s:%d: %s\n", file, n, kind
      else printf "%s:%d: %s: %s\n", file, n, kind, substr(text, 1, 140)
    }
    # Brackets are counted per paragraph, since Markdown wraps lines inside them.
    function endpara() {
      if (po != pc) hit(pline, "unbalanced ( ) in this paragraph", ptext)
      if (bo != bc) hit(pline, "unbalanced [ ] in this paragraph", ptext)
      po = pc = bo = bc = 0; pline = 0
    }
    function endsentence() {
      if (words > 30) hit(sline, "long sentence (" words " words)", stext)
      words = 0
    }
    {
      line = $0
      plain = line
      gsub(/https?:\/\/[^[:space:])>\]]+/, "URL", plain)
      gsub(/!\[/, "[", plain) # image syntax is not an exclamation
      gsub(/<!--.*-->/, "", plain)
    }
    # A blank line ends a paragraph.
    line ~ /^[[:space:]]*$/ { endsentence(); endpara(); prevword = ""; next }
    {
      lower = tolower(plain)
      # A repeated word counts only with nothing but a space between the two.
      n = split(lower, w, /[[:space:]]+/)
      for (i = 1; i <= n; i++) {
        core = w[i]
        gsub(/^[^a-z0-9]+|[^a-z0-9]+$/, "", core)
        if (core == "" || w[i] ~ /^[^a-z0-9]/) prevword = ""
        if (core == "") continue
        if (core == prevword && core !~ /^[0-9]+$/) hit(NR, "repeated word \"" core "\"", line)
        prevword = (w[i] ~ /[^a-z0-9]$/) ? "" : core
      }

      if (index(line, "—")) hit(NR, "em dash", line)
      if (line ~ / – /) hit(NR, "spaced en dash", line)
      if (plain ~ /(^|[^.])\.\.\.([^.]|$)/) hit(NR, "three dots (… or rewrite)", line)
      if (plain !~ /^[[:space:]]*\|/ && plain ~ /[^[:space:]]  +[^[:space:]]/) hit(NR, "double space", line)
      if (plain ~ /[[:alnum:]] +[,.;:!?]([[:space:]]|$)/) hit(NR, "space before punctuation", line)
      if (plain ~ /[[:alnum:])"] *!+([[:space:]"]|$)/) hit(NR, "exclamation mark", line)

      t = plain
      sub(/^[[:space:]]*[0-9a-z]\)/, "", t) # a) list markers
      if (!pline) { pline = NR; ptext = line }
      po += gsub(/\(/, "(", t); pc += gsub(/\)/, ")", t)
      bo += gsub(/\[/, "[", t); bc += gsub(/\]/, "]", t)

      if (plain ~ /(^|[^[:alpha:]])(TODO|TBD|FIXME|XXX)([^[:alpha:]]|$)/ ||
          lower ~ /lorem ipsum|\{\{[^}]*\}\}|\[(insert|add|link|todo|tbd|placeholder|your|name|date|number|url)[^]]*\]/)
        hit(NR, "placeholder", line)

      if (!sawcurly && (index(line, "“") || index(line, "”") || index(line, "’"))) sawcurly = NR
      if (!sawstraight && (index(plain, "\"") || plain ~ /[[:alpha:]]\047[[:alpha:]]/)) sawstraight = NR
    }
    # Headings: Title Case check, and they end any sentence count.
    /^#+[[:space:]]/ {
      endsentence(); endpara()
      h = plain; sub(/^#+[[:space:]]+/, "", h)
      m = split(h, hw, /[[:space:]]+/); long = 0; caps = 0
      for (i = 2; i <= m; i++) {
        if (length(hw[i]) <= 3) continue
        long++
        if (hw[i] ~ /^[A-Z][a-z]/) caps++
      }
      if (long >= 2 && caps == long) hit(NR, "Title Case heading", line)
      next
    }
    # Tables and list items: a list item starts a new sentence; tables are skipped.
    /^[[:space:]]*\|/ { endsentence(); next }
    /^[[:space:]]*([-*+]|[0-9]+[.)])[[:space:]]/ { endsentence() }
    {
      m = split(plain, tok, /[[:space:]]+/)
      for (i = 1; i <= m; i++) {
        if (tok[i] == "" || tok[i] ~ /^([-*+>]|[0-9]+[.)])$/) continue
        if (words == 0) { sline = NR; stext = line }
        words++
        if (tok[i] ~ /[.!?:]["\047)*_]*$/) endsentence()
      }
    }
    END {
      endsentence(); endpara()
      if (sawcurly && sawstraight) hit(sawcurly, "mixes curly and straight quotes (first straight one on line " sawstraight ")", "")
    }
  '

  if [ -n "$speller" ]; then
    prose "$2" | sed -E 's#https?://[^[:space:]]+##g' | $speller 2>/dev/null | sort -u >"$tmp/miss"
    if [ -f "$root/.proof-words" ]; then
      grep -vxFf "$root/.proof-words" "$tmp/miss" >"$tmp/miss2" || :
      mv "$tmp/miss2" "$tmp/miss"
    fi
    while IFS= read -r word; do
      [ -n "$word" ] || continue
      n=$(grep -nwF -- "$word" "$2" | head -1 | cut -d: -f1)
      printf '%s:%s: spelling?: %s\n' "$1" "${n:-?}" "$word"
    done <"$tmp/miss"
  fi

  if [ "$links" = 1 ]; then
    command -v curl >/dev/null 2>&1 || {
      echo "proof-check: --links needs curl" >&2
      return
    }
    grep -noE 'https?://[^][:space:])>"`'"'"']+' "$2" | sed -E 's/[.,;:!?]+$//' | sort -t: -k2 -u |
      while IFS=: read -r n url; do
        code=$(curl -s -o /dev/null -L --max-time 15 -A 'Mozilla/5.0 (proof-check)' -w '%{http_code}' "$url")
        case $code in
        2??) ;;
        403 | 429) printf '%s:%s: link blocks scripts (%s), open it by hand: %s\n' "$1" "$n" "$code" "$url" ;;
        000) printf '%s:%s: link did not answer: %s\n' "$1" "$n" "$url" ;;
        *) printf '%s:%s: link returns %s: %s\n' "$1" "$n" "$code" "$url" ;;
        esac
      done
  fi
}

run() {
  for src in "$@"; do
    if [ "$src" = - ]; then
      cat >"$tmp/stdin"
      check -text "$tmp/stdin"
    elif [ -f "$src" ]; then
      check "$src" "$src"
    else
      echo "proof-check: no such file: $src" >&2
    fi
  done
}

out=$(run "$@")
[ -z "$out" ] && exit 0
printf '%s\n' "$out"
exit 1
