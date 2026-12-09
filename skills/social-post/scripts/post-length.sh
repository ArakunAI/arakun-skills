#!/bin/sh
# Counts the characters in each post of a draft and compares them with a
# platform's limit. Posts in one file are split by lines that hold only ---.
#
#   sh post-length.sh x drafts.md          # one platform, a file
#   pbpaste | sh post-length.sh linkedin - # stdin
#   sh post-length.sh --list               # the platforms and their limits
#
# On X and Mastodon a link counts as 23 characters. On X an emoji counts as two.
# Where a platform hides text behind "more", it prints what shows before the fold.
#
# Exits 1 when a post is over the limit, 0 when all fit, 2 on a usage error.

limits='x 280 23 0
bluesky 300 0 0
mastodon 500 23 0
threads 500 0 0
linkedin 3000 0 210
instagram 2200 0 125
reddit-title 300 0 0
hn-title 80 0 0
youtube-title 100 0 0
youtube-description 5000 0 100
ph-name 40 0 0
ph-tagline 60 0 0
ph-description 260 0 0
discord 2000 0 0
email-subject 60 0 0'

usage() {
  echo "usage: post-length.sh PLATFORM FILE|-    (post-length.sh --list for platforms)" >&2
  exit 2
}

case "${1:-}" in
--list)
  printf '%-20s %6s  %s\n' platform limit notes
  printf '%s\n' "$limits" | while read -r p l u f; do
    notes=''
    [ "$u" != 0 ] && notes="links count as $u"
    [ "$f" != 0 ] && notes="${notes:+$notes, }about $f characters show before \"more\""
    printf '%-20s %6s  %s\n' "$p" "$l" "$notes"
  done
  exit 0
  ;;
'' | -h | --help) usage ;;
esac

[ $# -eq 2 ] || usage
platform=$1
src=$2
line=$(printf '%s\n' "$limits" | awk -v p="$platform" '$1 == p')
[ -n "$line" ] || {
  echo "unknown platform '$platform'; see --list" >&2
  exit 2
}
# shellcheck disable=SC2086 # split the table row into its four fields
set -- $line
limit=$2 urlw=$3 fold=$4

# wc -m counts characters only in a UTF-8 locale.
for loc in "${LC_ALL:-}" C.UTF-8 en_US.UTF-8 UTF-8; do
  [ -n "$loc" ] || continue
  if [ "$(printf 'é' | LC_ALL=$loc wc -m 2>/dev/null | tr -d ' ')" = 1 ]; then
    LC_ALL=$loc
    export LC_ALL
    break
  fi
done

tmp=$(mktemp -d) || exit 2
trap 'rm -rf "$tmp"' EXIT

if [ "$src" = - ]; then cat >"$tmp/in"; else cat "$src" >"$tmp/in" || exit 2; fi

# One file per post, without the blank lines around it.
awk -v dir="$tmp" '
  /^---[[:space:]]*$/ { n++; next }
  { out = dir "/post." (n + 1); print >> out; close(out) }
' "$tmp/in"

over=0
i=0
for f in "$tmp"/post.*; do
  [ -f "$f" ] || continue
  text=$(sed '/./,$!d' "$f") # drop leading blank lines; $() drops trailing ones
  [ -n "$text" ] || continue
  i=$((i + 1))
  counted=$text
  if [ "$urlw" != 0 ]; then
    pad=$(printf "%${urlw}s" '' | tr ' ' x)
    counted=$(printf '%s' "$text" | sed -E "s#https?://[^[:space:]]+#$pad#g")
  fi
  n=$(printf '%s' "$counted" | wc -m | tr -d ' ')
  if [ "$platform" = x ]; then
    # Emoji are 4-byte UTF-8 characters; X counts each as two.
    extra=$(printf '%s' "$counted" | LC_ALL=C tr -cd '\360-\364' | wc -c | tr -d ' ')
    n=$((n + extra))
  fi
  status=ok
  if [ "$n" -gt "$limit" ]; then
    status="over by $((n - limit))"
    over=1
  fi
  printf 'post %d: %d/%d %s\n' "$i" "$n" "$limit" "$status"
  if [ "$fold" != 0 ] && [ "$n" -gt "$fold" ]; then
    shown=$(printf '%s' "$text" | tr '\n' ' ' | cut -c1-"$fold")
    printf '  before "more": %s\n' "$shown"
  fi
done

[ "$i" -gt 0 ] || {
  echo "no posts found in $src" >&2
  exit 2
}
exit "$over"
