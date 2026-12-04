---
name: ui-copy
description: Use when writing or reviewing words in an interface - button labels, tooltips, placeholders, empty states, errors, notifications, confirm dialogs, progress and status text, settings - or when a string sounds vague, cheerful or robotic.
---

# ui-copy: say what happened, then stop

Interface text is read in a hurry, by someone in the middle of something else.
Every word costs them time. The project's own voice guide and glossary win over
this skill; where it has none, these rules are a good default.

## The four rules

1. **Plain words.** Write for someone who reads the language as their third, at
   2 a.m. Drop jargon you can drop. No idioms, puns or slang.
2. **Short sentences.** One idea each. If a sentence needs a semicolon, make it
   two.
3. **Facts before feelings.** Who did what, where, and what the person can do
   now. No cheering, no vague apologies, no blame.
4. **Name the thing.** Use real names: the file, the project, the person, the
   number. Never "something", "it" or "your item" when you know which.

## One word per thing

Use the project's glossary (`GLOSSARY.md`, a "words" section in the contributor
docs). If it has none, pick one word for each kind of thing, use it everywhere,
and write it down in the same pull request. Two words for one thing make people
think there are two things.

| Pick one | Not also |
| --- | --- |
| project | workspace, repo, space |
| delete | remove, trash, erase (when they do the same) |
| sign in | log in, login, sign on |
| notification | alert, message, ping |
| settings | preferences, options, config |

A new kind of thing gets its name once, in the glossary, before the first string
uses it.

## Where the words go

If the interface is translated, or might be:

- Put every string in the project's message files (`en.json`, `.arb`, `.po`,
  `.strings`, `.resx`) under a key that starts with its area
  (`settings-language-title`), next to that area's other keys.
- Give each key a description for translators: where it shows, whether it is a
  button or a title, and what each `{placeholder}` holds.
- Numbers and names go into the message as placeholders, with plurals in ICU
  form: `{count, plural, one {# file} other {# files}}`. **Never build a
  sentence by gluing strings together**: other languages change the word order.
- Reworded with the same meaning (a typo, a better word): keep the key, the
  translations still fit. A new meaning: a new key, so no language keeps showing
  the old one.
- Don't edit other languages' files when a translation tool exports them; fix
  the translation there.

## Recipes

### Buttons and menu items

- A verb and its object, in sentence case: `Save changes`, `Delete project`,
  `Export report`. Not `OK`, `Submit`, `Yes` or `Let's go!`.
- The label says what happens on click. If it opens something that asks for more
  input, end it with `…`: `Choose folder…`, `Rename…`.
- The confirm button repeats the verb of the question. `Delete project?` gets
  `Delete` and `Cancel`, never `OK`.
- One primary button per view. The others are plain.

### Tooltips

- Name the action, then the shortcut in brackets: `Reset zoom (Ctrl+0)`.
- On an icon-only button, say what it does, not what it is: `Remove from list`,
  not `Trash icon`.
- A fragment is fine, with no period. Keep it under about eight words.
- A tooltip adds a fact the label lacks, such as a side effect:
  `Archive. Members keep read access`.

### Placeholders

- Show what to type, or a real example: `Search files…`, `name@example.com`.
- Never put the only instruction in a placeholder; it disappears when the person
  types. Use a label for what the field is.

### Empty states

- Say what is missing, then how to get it, in one or two sentences:
  `No projects yet. Create a project to start.`
- `No … yet` when the person can add one; `No … in this folder` when it comes
  from somewhere else.
- When a filter or search hides everything, say so and offer a way out:
  `No results for "invoice". Clear the filters or try another word.`
- No mascot jokes, no "Nothing to see here!".

### Errors

Say what failed, why if you know, and what to do now.

- Start with `Could not` and the action: `Could not save the file`. Pick one
  form for the whole product; don't mix `Couldn't`, `Failed to`, `Unable to`.
- Then the cause in the person's terms: `Could not save report.pdf: the disk is
  full.`
- Then the next step, if there is one: `Free some space and try again.`
- Pass on the real error text from the system when it helps, after your
  sentence. Never hide it behind "Something went wrong".
- No `Oops`, no `Sorry`, no `Please try again later`. If a retry helps, give a
  `Try again` button.
- Never blame the person: `The link has expired`, not `You used an invalid link`.

### Notifications

- Who or what, where, what happened or what it needs:
  `Maria commented on Q3 budget.` `Export finished. 1,240 rows.`
- Put the name people scan for first. Numbers as digits.
- A notification that needs action says what to do, or carries a button that
  does it.

### Confirm dialogs

- The title is the question with the real name: `Delete "Q3 budget"?`
- The body says what is lost and what is kept, as facts:
  `Its 12 comments are deleted. Shared copies stay with their owners.`
- Ask only before something that can't be undone. An Undo afterwards beats a
  question before.

### Progress and status

- Progress is a verb in `-ing` with `…`, naming what is being asked:
  `Uploading 3 files…`, `Checking your sign-in…`.
- A status is an icon or dot plus a word, never color alone: `Passed`,
  `Failed`, `Running`, `Draft`.
- Done is a fact with a number: `3 files uploaded`, `Archived 4 projects`.

### Settings

- The label is a noun or a short verb phrase: `Reduce motion`, `Default branch`.
- The help line says what changes when it is on, not that it "allows" or
  "enables" something: `Videos don't play until you click them.`
- Say who it affects when that is not obvious: `Only on this device`.

## Form

- Sentence case everywhere: labels, titles, tabs, menus. Proper names keep their
  case.
- Periods end full sentences. Fragments (labels, tooltips, titles) have none.
- No exclamation marks. No emoji as icons.
- `…` (one character), not `...`. `›` between menu levels: `Settings › Privacy`.
- Shortcuts follow the platform: `Ctrl+K` on Linux and Windows, `⌘K` on macOS.
- Code, paths and commands are written exactly, in a monospace font where the
  interface has one.
- Plurals: both forms, never `(s)`. `1 file`, `3 files`.
- Address the person as "you" only when needed. The product speaks of itself by
  name ("Acme could not open the file"), not "we" or "I".

## Do and don't

| Do | Don't |
| --- | --- |
| Export finished. 1,240 rows. | Awesome!! Your export was successfully completed! |
| You're offline. Changes save when you reconnect. | Oops! Something went wrong. Please try again later. |
| Publish post | Let's do this! |
| Could not upload photo.jpg: it is larger than 20 MB. | Upload failed. |
| No messages yet | Looks pretty empty in here 👀 |
| Delete 2 projects? | Are you sure? |
| 3 checks failed on #1601 | Build is red |

## Check your work

Read every string you added or changed aloud, then check:

1. It names the real thing (person, file, number), not "it" or "something".
2. Each sentence holds one idea. No semicolons, no exclamation marks.
3. Buttons are verbs that say what happens. Confirm buttons repeat the verb.
4. Errors say what failed and what to do next, without blame or apology.
5. The words match the glossary, one word per thing.
6. Every new translatable string has a key, a translator description, and
   placeholders instead of glued strings.
7. Sentence case, `…` not `...`, no period on fragments.

When you review someone else's copy, quote the string, name the rule it breaks,
and give the rewrite.
