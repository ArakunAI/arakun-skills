---
name: tdd
description: Use when building a behavior or fixing a reproducible bug test-first ("tdd", "test-first", "red-green", "write a failing test"), in any language.
---

# tdd: test first

Red, green, refactor: watch the test fail for the right reason before writing the code,
then write only enough code to pass it.

Read the project's rules first (`AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md`); they win
over this skill. Outside `lfg`, the usual task rules apply: find or open the issue,
branch from the base branch, and open a draft at the end.

## Where the test goes

**Mirror what is there.** Find the tests nearest the code you change and copy their
placement, naming, helpers and fixtures:

```sh
git ls-files | grep -Ei '(test|spec)' | head -30     # the layout
git grep -ln '<function or module name>' -- '*test*' '*spec*'
```

Common layouts: a `mod tests` at the bottom of the Rust file; `foo.test.ts` next to
`foo.ts` or under `__tests__/`; `tests/test_foo.py`; `foo_test.go` beside `foo.go`.
Never start a second layout in a project that has one.

## Run one test

Take the command from the project first: its `AGENTS.md`, `package.json` scripts,
`Makefile`, `justfile`, or the CI workflow. Then narrow it:

| Stack | One test |
| --- | --- |
| Rust | `cargo test <name filter>` (`-p <crate>` in a workspace) |
| Vitest | `npx vitest run <file> -t "<name>"` |
| Jest | `npx jest <file> -t "<name>"` |
| pytest | `pytest path/test_foo.py::test_name` or `pytest -k "<expr>"` |
| Go | `go test ./pkg/... -run 'TestName$'` |
| JUnit (Gradle) | `./gradlew test --tests '<Class.method>'` |
| RSpec | `bundle exec rspec spec/foo_spec.rb:42` |

## The cycle

1. **Red.** Write one test for one behavior, named for the behavior
   (`keeps_the_tab_name_on_resize`). Run it. Done when it fails **and** the failure
   says the behavior is missing. A compile error, an import error or a crash in setup
   is not red yet: add a stub so the test runs and fails on its assertion.

2. **Green.** The smallest change that passes. Then run the tests of the whole module
   or file, not only the new one. Done when they all pass.

3. **Refactor** with the tests green: duplication, names (the project's glossary or
   domain words, if it has one), shared code where both callers can reach it. Run the
   tests again.

4. **Next behavior:** back to 1. Edge cases are their own tests: zero, empty, the
   largest value, a non-ASCII name, a Windows path, a timeout.

5. **Finish.** Inside `lfg`, hand back at its checks step. On its own: the `lfg`
   skill's `scripts/checks.sh --run`, or the project's own check command, then the
   `anti-slop` pass. Commit the test together with the code that makes it pass: a
   commit with a failing test breaks `git bisect`.

## Traps

- **Reuse before you add.** Search for a helper before writing one
  (`git grep -n 'fn <likely_name>\|def <likely_name>\|function <likely_name>'`).
- **Test behavior, not wiring.** Assert what a caller sees, not that a mock was called.
- **UI behavior** is tested on the model or state, not on pixels; screenshots are the
  `design-review` skill's job.
- **No tests that read this machine:** a real home folder, network, clock or the
  user's accounts. Use temp dirs, fakes and fixed times.
- **A bug fix** starts with the test that reproduces the report. If you cannot make
  one fail, switch to `debug`.
