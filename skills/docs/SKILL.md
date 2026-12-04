---
name: docs
description: Use when changing a README, the docs folder, contributor or agent rules (AGENTS.md, CLAUDE.md, CONTRIBUTING.md), a glossary, an architecture decision record, a changelog, or documentation generated from code.
---

# docs: the written parts

Docs change in the same pull request as the code they describe. A command, flag or
setting that changed without its docs is a bug for the next reader.

## Which file

Look at how the project already splits its docs before adding a page. Typical
homes:

| Change | Where |
| --- | --- |
| Install, first run, the main commands | `README.md` |
| A command, flag, setting, environment variable or file path | its page in `docs/`, or the README section that lists them |
| A rule for contributors | `CONTRIBUTING.md` first; then the short form in `AGENTS.md` or `CLAUDE.md` if the project keeps one for agents |
| A word the project uses | the glossary (`GLOSSARY.md`, `docs/glossary.md`) |
| A lasting decision and why it was made | a new ADR in `docs/adr/` (or `docs/decisions/`), numbered after the last |
| Something a user notices in a release | the changelog (the `release-notes` skill) |
| A problem someone will meet again, and its fix | a troubleshooting page, if the project has one |

When two files say the same thing, one is the source and the other links to it.
Update the source and check the copy still agrees.

## Generated docs

Tables and pages built from code (a CLI reference, a list of settings, an API
reference, a config schema) say so in a header comment, or a script in the
project writes them. **Don't edit them by hand.** Find the generator (search the
file's first lines, `package.json` scripts, the `Makefile`, the CI job that checks
it), run it, and commit what changed.

## Writing

- Plain, short sentences in the project's voice. One idea each.
- Say why, not only what: the constraint, the bug it avoids.
- Use the glossary's words, the same word for the same thing every time.
- Show the command the reader runs, in a code block they can copy.
- Interface text follows `ui-copy`; run the `anti-slop` pass on what you wrote.

## Links and anchors

Renaming a heading breaks its `#anchor` in every file that links to it. Search
before you rename:

```sh
grep -rn '#<old-anchor>' --include='*.md' .
```

Moving a file breaks relative links into it. Run the project's link check if it
has one (a script, or a CI job). Otherwise:

```sh
npx markdown-link-check <file>.md     # or: lychee --offline .
```

## Done when

The docs match the code in the same pull request, generated files were
regenerated, and no link or anchor broke. The commit type is `docs` when only
docs change.
