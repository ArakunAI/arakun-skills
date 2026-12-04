---
name: deps
description: Use when adding, updating or removing a dependency (a crate, npm package, Python package or Go module), handling a Dependabot or Renovate pull request, or when a license or advisory check fails.
---

# deps: every dependency is code you ship

A new dependency is code you run, ship and license. Prefer what the project already
has; add a package only when it saves real work. The project's own rules
(`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`) win over this skill.

## Before adding one

1. **Is it already there?** Read the manifest and the lockfile. A package can be in
   the tree already, pulled in by another one:

   | Ecosystem | Manifest | Who pulls it in |
   | --- | --- | --- |
   | Rust | `Cargo.toml` (and `[workspace.dependencies]`) | `cargo tree -i <crate>` |
   | npm, pnpm, yarn, bun | `package.json` | `npm ls <pkg>`, `pnpm why <pkg>`, `yarn why <pkg>` |
   | Python | `pyproject.toml`, `requirements*.txt` | `uv tree`, `pipdeptree -r -p <pkg>`, `poetry show --tree` |
   | Go | `go.mod` | `go mod why -m <module>` |

   The standard library or a few lines of your own code often do the job.

2. **The license.** Find the project's policy: `deny.toml` (`[licenses] allow`),
   a `license-checker` or `licensee` config, a list in `CONTRIBUTING.md`, or the
   CI job that checks it. A package under a license the policy doesn't allow, or
   any copyleft license (GPL, LGPL, AGPL, MPL) when there is no policy, needs the
   **user's yes before you add it**. Never widen the allow-list on your own.

   | Ecosystem | See the license before adding |
   | --- | --- |
   | Rust | `cargo info <crate>` |
   | npm | `npm view <pkg> license dependencies` |
   | Python | the `License` and `Requires-Dist` fields on PyPI, or `pip show <pkg>` once installed |
   | Go | the `LICENSE` file in the module's repository; `pkg.go.dev` shows it |

3. **Weight and health.** Count what it pulls in (`cargo tree -p <crate> -e normal`,
   `npm ls --all <pkg>`, `uv tree --package <pkg>`, `go mod graph`). Check the last
   release date, open security advisories, and whether one person maintains it.
   A native library (C, a system package) makes builds harder on some platforms:
   say so.

Done when you can name the package, its license, what it pulls in, and why the
project's existing code can't do the job.

## Adding or updating

- Use the package manager, not a hand edit, so the lockfile follows:
  `cargo add`, `npm install`, `pnpm add`, `uv add`, `poetry add`, `go get`.
- Put it where the project puts shared dependencies (a Cargo workspace, a pnpm
  catalog, a monorepo root). Mark it optional or dev-only when only a feature or
  the tests use it.
- **Commit the lockfile** with it (`Cargo.lock`, `package-lock.json`,
  `pnpm-lock.yaml`, `uv.lock`, `poetry.lock`, `go.sum`). Builds with `--locked`,
  `npm ci` or `--frozen-lockfile` fail otherwise.
- **Two commits:** the dependency alone (`build(deps): add <pkg> for <what>`),
  then the code that uses it as its own `feat` or `fix`. A reviewer reads the
  dependency change in one place.
- Build and run the checks (`lfg`'s `scripts/checks.sh`). Say under "Ran" in the
  pull request which license or audit commands you ran.

Removing one: delete the uses, then the dependency, then check nothing else
still needs it (the "who pulls it in" command above).

## Dependabot and Renovate pull requests

1. Read the changelog or release notes between the two versions for breaking
   changes. A major version gets a closer look at what the project calls.
2. Run the checks for what uses it.
3. Comment on the pull request with what you read and what you ran.
4. **Don't merge it.** Merging is a person's job.

A failing update: fix the code in the same pull request only when the user asks;
otherwise say what breaks in the comment.

## Advisories

A security audit (`cargo deny`, `cargo audit`, `npm audit`, `pip-audit`,
`govulncheck`) can fail on the default branch with no change, when a new advisory
appears.

- A fixed version exists: update to it, in its own pull request.
- No fix yet: open an issue with the advisory id, what in the project reaches the
  vulnerable code, and ask the user before adding it to an ignore list.

## Never

- Add a license to the allow-list or an advisory to the ignore list without asking.
- Bump the language toolchain (`rust-toolchain.toml`, `.nvmrc`, `python_requires`,
  the `go` line) in the same pull request as a dependency.
- Delete and regenerate a whole lockfile to fix one package: it updates everything.
