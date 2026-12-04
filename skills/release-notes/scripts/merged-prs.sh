#!/bin/sh
# Lists the pull requests merged since the last release tag, one per line:
#   #<number>  <title>  @<author>  [labels]
# Commits whose Conventional Commits type a user never sees (build, ci, test, docs,
# chore, refactor, style) are left out unless --all is given.
#
#   sh merged-prs.sh                  # since the last tag, up to origin/HEAD
#   sh merged-prs.sh --since v1.2.0   # since a tag or any ref
#   sh merged-prs.sh --to <ref>       # up to another ref
#   sh merged-prs.sh --all            # keep every type
#   sh merged-prs.sh --no-gh          # git only: no labels, commit author instead of login
#
# Reads the pull request number from squash subjects ("title (#123)") and merge
# commits ("Merge pull request #123 from ..."). With gh signed in, the author login
# and labels come from GitHub. Exits 1 when nothing is listed.
set -eu

since="" to="" all=0 use_gh=1
while [ $# -gt 0 ]; do
  case $1 in
  --since) since=$2; shift 2 ;;
  --to) to=$2; shift 2 ;;
  --all) all=1; shift ;;
  --no-gh) use_gh=0; shift ;;
  -h | --help) sed -n '2,15p' "$0"; exit 0 ;;
  *) echo "unknown argument: $1" >&2; exit 2 ;;
  esac
done

git rev-parse --git-dir >/dev/null
if [ -z "$to" ]; then
  to=$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null) || to=HEAD
fi
if [ -z "$since" ]; then
  since=$(git describe --tags --abbrev=0 "$to" 2>/dev/null) || {
    echo "No tag before $to. Fetch the tags (git fetch --tags) or pass --since <ref>." >&2
    exit 1
  }
fi
echo "Pull requests merged in $since..$to" >&2

# Pull request details from GitHub, joined on the number: "<n>\t@login\tlabel, label".
details=""
if [ "$use_gh" = 1 ] && command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  date=$(git log -1 --format=%cs "$since")
  details=$(gh pr list --state merged --search "merged:>=$date" --limit 1000 \
    --json number,author,labels \
    --jq '.[] | "\(.number)\t@\(.author.login)\t\([.labels[].name] | join(", "))"' 2>/dev/null) || details=""
fi

skip='^(build|ci|test|tests|docs|chore|refactor|style)(\([^)]*\))?!?:'
out=$(git log --first-parent --format='%H%x09%an%x09%s' "$since..$to" |
  while IFS="$(printf '\t')" read -r sha author subject; do
    n=$(printf '%s' "$subject" | sed -n 's/^Merge pull request #\([0-9][0-9]*\).*/\1/p')
    if [ -n "$n" ]; then
      # A merge commit's subject is the branch; the title is the body's first line.
      title=$(git log -1 --format=%b "$sha" | sed -n '/./{p;q;}')
    else
      n=$(printf '%s' "$subject" | sed -n 's/.*(#\([0-9][0-9]*\))[[:space:]]*$/\1/p')
      title=$(printf '%s' "$subject" | sed 's/[[:space:]]*(#[0-9][0-9]*)[[:space:]]*$//')
    fi
    [ -n "$n" ] || continue
    if [ "$all" = 0 ] && printf '%s' "$title" | grep -Eqi "$skip"; then continue; fi
    who="$author" labels=""
    if [ -n "$details" ]; then
      row=$(printf '%s\n' "$details" | awk -F '\t' -v n="$n" '$1 == n { print; exit }')
      if [ -n "$row" ]; then
        who=$(printf '%s' "$row" | cut -f2)
        labels=$(printf '%s' "$row" | cut -f3)
      fi
    fi
    if [ -n "$labels" ]; then
      printf '#%s\t%s\t%s\t[%s]\n' "$n" "$title" "$who" "$labels"
    else
      printf '#%s\t%s\t%s\n' "$n" "$title" "$who"
    fi
  done)

[ -n "$out" ] || { echo "Nothing user-facing merged in $since..$to." >&2; exit 1; }
printf '%s\n' "$out"
