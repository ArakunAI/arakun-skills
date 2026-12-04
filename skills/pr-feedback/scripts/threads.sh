#!/bin/sh
# shellcheck disable=SC2016 # $vars in the GraphQL queries are GraphQL, not shell
# Review threads on a pull request, through gh.
#
#   sh threads.sh [list] [<pr>]           # unresolved threads (default: this branch's pull request)
#   sh threads.sh all [<pr>]              # every thread, resolved or not
#   sh threads.sh resolve <thread-id>     # mark one thread resolved
#   sh threads.sh reply <pr> <comment-id> <body>   # reply in the thread of a comment
#
# Each thread prints its id (for resolve), file and line, and every comment with its
# author and its comment id (for reply).
set -e
command -v gh >/dev/null || {
  echo "threads.sh needs the GitHub CLI (gh)." >&2
  exit 2
}

repo() { gh repo view --json owner,name --jq '.owner.login + " " + .name'; }

pr_number() {
  if [ -n "${1:-}" ]; then echo "$1"; else gh pr view --json number --jq .number; fi
}

list() { # filter pr
  set -- "$1" "$(pr_number "${2:-}")"
  # shellcheck disable=SC2046 # owner and name are one word each
  set -- "$1" "$2" $(repo)
  gh api graphql --paginate -F n="$2" -f owner="$3" -f name="$4" -f query='
    query($owner: String!, $name: String!, $n: Int!, $endCursor: String) {
      repository(owner: $owner, name: $name) {
        pullRequest(number: $n) {
          reviewThreads(first: 50, after: $endCursor) {
            pageInfo { hasNextPage endCursor }
            nodes {
              id isResolved isOutdated path line originalLine
              comments(first: 30) { nodes { databaseId author { login } body } }
            }
          }
        }
      }
    }' --jq '.data.repository.pullRequest.reviewThreads.nodes[]
      | select('"$1"')
      | "thread \(.id)\(if .isResolved then " (resolved)" else "" end)\(if .isOutdated then " (outdated)" else "" end)\n  \(.path):\(.line // .originalLine // "-")\n"
        + ([.comments.nodes[] | "  - \(.author.login // "ghost") [comment \(.databaseId)]: \(.body | gsub("<[^>]+>"; "") | split("\n") | map(gsub("^\\s+|\\s+$"; "")) | map(select(length > 0)) | .[0] // "" | .[0:200])"] | join("\n"))
        + "\n"'
}

case "${1:-list}" in
list) list '.isResolved | not' "${2:-}" ;;
all) list 'true' "${2:-}" ;;
[0-9]*) list '.isResolved | not' "$1" ;;
resolve)
  [ -n "${2:-}" ] || {
    echo "usage: threads.sh resolve <thread-id>" >&2
    exit 2
  }
  gh api graphql -f id="$2" -f query='
    mutation($id: ID!) { resolveReviewThread(input: { threadId: $id }) { thread { id isResolved } } }' \
    --jq '"resolved \(.data.resolveReviewThread.thread.id)"'
  ;;
reply)
  [ $# -ge 4 ] || {
    echo "usage: threads.sh reply <pr> <comment-id> <body>" >&2
    exit 2
  }
  # shellcheck disable=SC2046
  set -- "$2" "$3" "$4" $(repo)
  gh api "repos/$4/$5/pulls/$1/comments/$2/replies" -f body="$3" --jq '"replied: \(.html_url)"'
  ;;
*)
  sed -n '3,11p' "$0" >&2
  exit 2
  ;;
esac
