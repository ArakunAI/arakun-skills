# Arakun skills

The skills the [Arakun](https://arakun.dev) team's agents use every day, rewritten
to work in any repository. They take a task from an issue to a ready pull request,
and cover the steps in between: planning, test-first work, debugging, review, red
CI, review comments, handoffs, and interface design and copy.

Each skill reads your project's own rules first (`AGENTS.md`, `CLAUDE.md`,
`CONTRIBUTING.md`, the pull request template) and follows them over its own. It
finds commands in your scripts and CI instead of guessing them.

## Install

```sh
npx skills add ArakunHQ/arakun-skills                 # pick skills and agents interactively
npx skills add ArakunHQ/arakun-skills --skill lfg     # one skill
```

Works with Claude Code, Codex, Cursor, OpenCode and the other agents the
[`skills` CLI](https://github.com/vercel-labs/skills) supports. Browse them on
[skills.sh](https://skills.sh).

As a Claude Code plugin:

```sh
/plugin marketplace add ArakunHQ/arakun-skills
/plugin install arakun-skills@arakun
```

## The skills

### Ship a change

| Skill | Use it when |
| --- | --- |
| [`lfg`](skills/lfg/SKILL.md) | A task should go all the way, from issue to ready pull request, without check-ins |
| [`plan`](skills/plan/SKILL.md) | The task is large or unclear: settle the approach and write a plan first |
| [`spike`](skills/spike/SKILL.md) | You want a throwaway experiment that answers one question |
| [`explore`](skills/explore/SKILL.md) | You want to know how something works, with `file:line` evidence, and no change |
| [`handoff`](skills/handoff/SKILL.md) | You stop before the task is done and someone else picks it up |

### Write the code

| Skill | Use it when |
| --- | --- |
| [`tdd`](skills/tdd/SKILL.md) | Building a behavior or fixing a bug test-first |
| [`debug`](skills/debug/SKILL.md) | Something is broken: find the cause before any fix |
| [`refactor`](skills/refactor/SKILL.md) | Changing structure without changing behavior |
| [`deps`](skills/deps/SKILL.md) | Adding, updating or removing a dependency, or a Dependabot pull request |
| [`docs`](skills/docs/SKILL.md) | Changing the README, docs, agent rules or decision records |

### Review and merge-ready

| Skill | Use it when |
| --- | --- |
| [`anti-slop`](skills/anti-slop/SKILL.md) | Before a commit or pull request, or when text reads as filler |
| [`review`](skills/review/SKILL.md) | Reviewing a diff, a branch or someone's pull request |
| [`pr-feedback`](skills/pr-feedback/SKILL.md) | A pull request has review comments, from a person or a bot |
| [`ci-red`](skills/ci-red/SKILL.md) | A check failed and you want it fixed within a fixed budget |
| [`stack`](skills/stack/SKILL.md) | New work depends on a pull request that is not merged yet |
| [`release-notes`](skills/release-notes/SKILL.md) | Writing the changelog entry for a release |
| [`triage`](skills/triage/SKILL.md) | Sorting and labelling issues in Linear or GitHub |

### Interface

| Skill | Use it when |
| --- | --- |
| [`design-ui`](skills/design-ui/SKILL.md) | Designing a new screen, dialog or flow before building it |
| [`design-review`](skills/design-review/SKILL.md) | Checking how a UI change looks and behaves, from screenshots |
| [`design-system`](skills/design-system/SKILL.md) | Adding or changing a design token or shared component |
| [`ui-copy`](skills/ui-copy/SKILL.md) | Writing or reviewing labels, errors, empty states and other interface text |

## How they fit together

`lfg` is the spine. It opens or claims the issue, branches, hands the work to the
mode that fits (`debug`, `tdd`, `refactor`, `design-ui`, `deps`), runs the checks
and the `anti-slop` pass, opens a draft, waits for CI (`ci-red` if it fails),
answers review comments (`pr-feedback`), and marks the pull request ready. It
never merges: that stays a person's job.

Every mode works on its own too. Say "debug this crash" or "review #123" and the
matching skill runs without `lfg`.

## Helpers

Some skills ship small POSIX shell scripts. They need only `git`, and `gh` for
GitHub:

| Script | What it does |
| --- | --- |
| `lfg/scripts/checks.sh` | Prints, or runs with `--run`, the quick checks for what your branch changed (npm, Cargo, Python, Go, Make, shell) |
| `anti-slop/scripts/slop-check.sh` | Lists filler words, narrating comments and debug leftovers in the lines your branch adds, its commits, or any text |
| `pr-feedback/scripts/threads.sh` | Lists a pull request's unresolved review threads, resolves them and replies |
| `release-notes/scripts/merged-prs.sh` | Lists the pull requests merged since the last tag |

Add your project's own filler words to `.slop-words` at the repository root, one
extended regex per line.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Run `sh tools/validate.sh` before a pull
request.

## License

[MIT](LICENSE)
