# Contributing to the Arakun skill pack

These skills started as the agent skills of the [Arakun](https://github.com/ArakunHQ/arakun)
repository and were rewritten to work in any repository. Keep them that way.

## Layout

```
skills/<name>/SKILL.md        the skill
skills/<name>/scripts/*.sh    helpers it runs (POSIX sh, no dependencies beyond git and gh)
skills/<name>/*.md            longer reference it links to, read only when needed
```

`npx skills add ArakunHQ/arakun-skills` finds every `skills/<name>/SKILL.md`. The
same folder is a Claude Code plugin through `.claude-plugin/`.

## Rules for a skill

- **Frontmatter:** `name` (lowercase, hyphens, the same as the folder) and a
  `description` that starts with "Use when" and names the phrases a person types
  ("lfg", "why is CI red"). The agent reads only the description to decide.
- **The project wins.** A skill never assumes a language, a tracker or a folder.
  It reads the project's own rules first (`AGENTS.md`, `CLAUDE.md`,
  `CONTRIBUTING.md`, the pull request template) and says that they override it.
- **Find, don't guess.** Commands, checks and branch names come from the project
  (its scripts, `package.json`, `Makefile`, CI workflows) or from `gh`, never from
  memory. The base branch is `origin/HEAD`, not a hard-coded `main`.
- **Optional tools stay optional.** Linear when its tools are there, otherwise
  `gh`. A skill still works with only `git`.
- **Steps end in "Done when".** Each step says how the agent knows it is finished.
- **Name other skills** in backticks (`debug`, `anti-slop`); don't copy their steps.
- **Scripts** are referenced from the skill's folder (`scripts/checks.sh` in this
  skill's folder), exit non-zero on failure, and print what they did.
- **Voice:** plain, short sentences, one idea each. Facts, then what to do. Run
  `sh skills/anti-slop/scripts/slop-check.sh --text skills/<name>/SKILL.md`.
- **Safety rules stay:** never merge, never approve someone's pull request, never
  `git stash` or `pkill -f` on a shared machine, never `--no-verify`, never resolve
  a review thread that no pushed commit fixed.

## Check before a pull request

```sh
sh tools/validate.sh
```
