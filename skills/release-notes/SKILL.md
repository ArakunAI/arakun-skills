---
name: release-notes
description: Use when preparing a release, bumping a version, or writing a changelog entry or GitHub release notes from the pull requests merged since the last tag.
---

# release-notes: what changed, for the people who use it

A pull request title says what the code does. A release note says what the reader
notices. This skill turns the first into the second. The project's own release
rules (a `CHANGELOG.md` header, `release-notes/README.md`, `CONTRIBUTING.md`) win
over this skill.

## Steps

1. **Find where notes live and their shape.** Look for `CHANGELOG.md`,
   `release-notes/`, `docs/changelog*`, or past GitHub releases
   (`gh release view --json body --jq .body`). Read the last two entries: their
   headings, grouping, tense and whether they name pull requests. A changelog
   tool (changesets, release-please, git-cliff, towncrier) means the entry goes
   where that tool reads it, in its format. Done when you can say the file and
   copy the shape.

2. **List what merged.** Fetch the tags first: without them the list is empty.

   ```sh
   git fetch origin --tags
   sh scripts/merged-prs.sh                 # in this skill's folder
   sh scripts/merged-prs.sh --since v1.4.0  # since a given tag or ref
   ```

   It prints one pull request per line, without `build`, `ci`, `test`, `docs`,
   `chore`, `refactor` and `style` commits (`--all` keeps them). Done when the
   list is not empty. An empty list means no tags, a range with nothing merged,
   or a history without pull request numbers: ask the user.

3. **Find the effect.** For each one, read its body until you can say in one
   sentence what a user notices, or decide they notice nothing:

   ```sh
   gh pr view <number> --json title,body,labels --jq '.title, .body'
   ```

   A `feat` can be invisible (behind a flag); a `refactor` can fix a visible
   bug. Judge by the body, not the type. Done when every line is a sentence or
   dropped as unseen.

4. **Write the entry** in the project's shape. Group by what the reader uses
   (an area, a screen, a command), not by commit type. Put breaking changes and
   anything the reader must do first, with the exact step.

5. **Check it** against the rules below, run the project's changelog check if
   it has one, and run the `anti-slop` pass on the text.

6. **Ship.** The version bump and the entry go in the same pull request, as the
   project asks (`chore(release): <version>` is common). Publishing the release
   is a person's job unless the user asked you to do it.

## Writing the sentences

- The reader uses the product every day and has never read its code.
- Say what changed for them, in the present tense: "Search now finds files by
  their path." Not "Added path matching to the search index."
- One change per sentence. The thing first, then what it does now.
- No file, function, class or setting-key names unless the reader types them.
- No pull request numbers or authors, unless the project's format has them.
- No marketing words ("powerful", "seamless", "exciting", "we're thrilled").
- A fix says what was wrong and when: "Pasting a long URL no longer freezes
  the editor on Windows."
- A breaking change says what to do: "Rename `config.yml` to `app.yml`; the old
  name is no longer read."

## Before and after

> feat(search): implement fuzzy path matching in indexer (#812)

> Search finds a file when you type part of its folder path.

## After the release

To fix a published entry, edit the GitHub release (`gh release edit <tag>
--notes-file <file>`) and the changelog file, so both agree.
