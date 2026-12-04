---
name: triage
description: Use when sorting, labelling or grooming issues in Linear or GitHub Issues, finding duplicates, or deciding what an incoming issue needs before anyone works on it.
---

# triage: sort the issues

Every issue leaves triage with a type, an area, a priority, and a state that says
who can pick it up next. The project's own rules for issues (a tracker guide in
`docs/`, `CONTRIBUTING.md`, issue templates) win over this skill.

## Learn the project's fields first

Use the labels, states and scales the project already has; don't bring your own.

| | Linear | GitHub |
| --- | --- | --- |
| Labels | `list_issue_labels` for the team | `gh label list --limit 200` |
| States | `list_issue_statuses` | open and closed, plus labels |
| Priority, estimate | the team's settings | labels, or a Projects field |

Map the state labels below onto the project's own names (`needs-info` may be
`question` or `waiting-for-reporter`). If a role has no label at all, report that
and use a comment instead.

## For each issue

1. **Read all of it:** the body, every comment (all pages: `list_comments`, or
   `gh issue view <n> --comments`), and the screenshots (Linear's
   `extract_images`). Note the version and platform.
2. **Duplicate?** Search open and closed issues for the same symptom
   (`list_issues` with a `query` and closed states, or
   `gh issue list --search "<words>" --state all`). A duplicate is closed as one,
   linking the original (`duplicateOf` in Linear, "Duplicate of #n" on GitHub),
   with a comment.
3. **Fields.** One type (bug, feature, improvement), the area, a priority and an
   estimate on the project's scale. Urgent means it is broken for people now.
   Add and remove labels one by one (Linear `addLabels` / `removeLabels`,
   `gh issue edit --add-label`); never replace the whole set.
4. **State**, exactly one:

   | State | When | Also |
   | --- | --- | --- |
   | `needs-info` | the report can't be acted on yet | ask the reporter one specific question |
   | `ready-for-agent` | fully specified: what is wrong, where, and how to tell it is fixed | add what you found to the issue |
   | `ready-for-human` | needs judgment, design, access or a decision an agent lacks | say which |
   | `wontfix` | out of scope or working as intended | comment why, then close |

   Remove the incoming label (`needs-triage`, `new`) once a state is set.
5. **Too big?** Work that needs several pull requests gets sub-issues, or a
   project with one issue per pull request.

Done when every issue in the batch has a type, area, priority and state, or a
comment saying why it can't have one yet.

## Ask the user before

- creating a label, team, project or cycle;
- closing an issue someone else opened in the last month;
- setting Urgent, or lowering a priority someone else set;
- writing anything that promises a date.

## Report

A short table: issue, what you set, and why for anything not obvious. List
duplicates you closed, and issues you left for the user to decide.
