#!/bin/sh
# Prints the quick checks that apply to what this branch changed, taken from the
# project itself. With --run it also runs them, in order, and stops at the first
# that fails.
#
#   sh checks.sh          # print them
#   sh checks.sh --run    # run them
#
# "Changed" is everything since the branch left origin/HEAD, committed or not, plus
# untracked files. The order of preference:
#   1. the project's own entry point: an executable scripts/check, a `check` recipe in
#      a justfile, or a `check` target in a Makefile; if one exists, only that runs;
#   2. otherwise, per ecosystem whose files changed: package.json scripts, Cargo,
#      Python (ruff, mypy or pyright, pytest), Go, and shellcheck.
# CI runs the full suite; these are the quick ones.
root=$(git rev-parse --show-toplevel) || exit 1
cd "$root" || exit 1

mode=${1:-}
case $mode in '' | --run) ;; *)
  echo "usage: checks.sh [--run]" >&2
  exit 2
  ;;
esac

base_ref() {
  for ref in "$(git symbolic-ref -q --short refs/remotes/origin/HEAD 2>/dev/null)" origin/main origin/master; do
    [ -n "$ref" ] && git rev-parse -q --verify "$ref" >/dev/null 2>&1 && {
      echo "$ref"
      return
    }
  done
  echo HEAD
}

base=$(git merge-base "$(base_ref)" HEAD 2>/dev/null) || base=HEAD
files=$({
  git diff --name-only --diff-filter=d "$base"
  git ls-files --others --exclude-standard
} | sort -u)
[ -n "$files" ] || {
  echo "Nothing changed since $(base_ref)."
  exit 0
}

has() { printf '%s\n' "$files" | grep -Eq "$1"; }
pick() { printf '%s\n' "$files" | grep -E "$1" | paste -sd' ' -; }
cmds=""
add() { cmds="$cmds$1
"; }
note() { echo "note: $1"; }

# 1. The project's own entry point.
if [ -x scripts/check ]; then
  add "scripts/check"
elif [ -f justfile ] || [ -f Justfile ]; then
  jf=justfile
  [ -f justfile ] || jf=Justfile
  grep -Eq '^check( [^:]*)?:' "$jf" && command -v just >/dev/null && add "just check"
fi
if [ -z "$cmds" ] && [ -f Makefile ] && grep -Eq '^check:' Makefile; then
  add "make check"
fi

if [ -n "$cmds" ]; then
  note "using the project's own check command; read it if a change needs more."
else
  # 2a. JavaScript and TypeScript: the nearest package.json of each changed file.
  pkgdirs=$(printf '%s\n' "$files" | while IFS= read -r f; do
    d=$(dirname "$f")
    while :; do
      if [ -f "$d/package.json" ]; then
        echo "$d"
        break
      fi
      [ "$d" = . ] && break
      d=$(dirname "$d")
    done
  done | sort -u)
  for d in $pkgdirs; do
    pm=npm
    for l in "$d" .; do
      if [ -f "$l/pnpm-lock.yaml" ]; then pm=pnpm; break; fi
      if [ -f "$l/yarn.lock" ]; then pm=yarn; break; fi
      if [ -f "$l/bun.lock" ] || [ -f "$l/bun.lockb" ]; then pm=bun; break; fi
      if [ -f "$l/package-lock.json" ]; then pm=npm; break; fi
    done
    pre=""
    [ "$d" != . ] && pre="cd $d && "
    for s in format:check lint typecheck check-types test; do
      grep -Eq "\"$s\"[[:space:]]*:" "$d/package.json" || continue
      if [ "$s" = test ]; then
        add "(${pre}CI=true $pm run $s)"
      else
        add "(${pre}$pm run $s)"
      fi
    done
  done

  # 2b. Rust.
  if [ -f Cargo.toml ] && has '\.rs$|(^|/)Cargo\.(toml|lock)$'; then
    locked=""
    [ -f Cargo.lock ] && locked=" --locked"
    add "cargo fmt --all --check"
    add "cargo clippy$locked --all-targets -- -D warnings"
    add "cargo test$locked"
    has '(^|/)Cargo\.(toml|lock)$' && note "Cargo.toml or Cargo.lock changed: commit Cargo.lock with it."
  fi

  # 2c. Python.
  if has '\.py$|(^|/)pyproject\.toml$'; then
    run=""
    if [ -f uv.lock ]; then
      run="uv run "
    elif [ -f poetry.lock ]; then run="poetry run "; fi
    py=$(pick '\.py$')
    cfg="pyproject.toml setup.cfg tox.ini ruff.toml .ruff.toml mypy.ini pytest.ini pyrightconfig.json"
    conf() { for c in $cfg; do [ -f "$c" ] && grep -Eq "$1" "$c" && return 0; done; return 1; }
    if [ -n "$py" ] && { [ -f ruff.toml ] || [ -f .ruff.toml ] || conf 'tool\.ruff|ruff'; }; then
      add "${run}ruff check $py"
      add "${run}ruff format --check $py"
    fi
    if [ -f mypy.ini ] || conf 'tool\.mypy|\[mypy'; then
      add "${run}mypy ${py:-.}"
    elif [ -f pyrightconfig.json ] || conf 'tool\.pyright'; then
      add "${run}pyright ${py}"
    fi
    if [ -f pytest.ini ] || [ -f conftest.py ] || [ -d tests ] || conf 'tool\.pytest|\[pytest'; then
      add "${run}pytest -q"
    fi
  fi

  # 2d. Go.
  if [ -f go.mod ] && has '\.go$|(^|/)go\.(mod|sum)$'; then
    gofiles=$(pick '\.go$')
    [ -n "$gofiles" ] && add "test -z \"\$(gofmt -l $gofiles)\" || { gofmt -l $gofiles; false; }"
    add "go vet ./..."
    add "go test ./..."
  fi
fi

# Shell scripts, whatever else runs.
sh_files=$(pick '\.(sh|bash)$')
if [ -n "$sh_files" ]; then
  if command -v shellcheck >/dev/null; then
    add "shellcheck $sh_files"
  else
    note "shell scripts changed and shellcheck is not installed: CI may still run it."
  fi
fi

if [ -z "$cmds" ]; then
  note "found no checks for these files. Read the project's CI workflows (.github/workflows/) for what runs."
  exit 0
fi

if [ "$mode" != --run ]; then
  printf '%s' "$cmds"
  exit 0
fi

printf '%s' "$cmds" | while IFS= read -r c; do
  [ -n "$c" ] || continue
  echo "==> $c"
  sh -c "$c" || {
    echo "FAILED: $c"
    exit 1
  }
done || exit 1
echo "All checks passed."
