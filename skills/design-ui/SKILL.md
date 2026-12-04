---
name: design-ui
description: Use when designing a new screen, page, dialog, flow or interaction before building it, or redesigning one - deciding what it shows, its states and how it behaves, with a mockup the user approves.
---

# design-ui: design it before you build it

Settle what the person sees and does before the code, so the build is only
building. The output is a short design and a mockup the user approved. Works for
web, native and desktop interfaces alike.

## Steps

1. **The job.** Who opens this, from where, and what they want done. Name the one
   main action. Read the issue, then look at what exists today: run the app the
   way the project does (its README, `npm run dev`, a Storybook) and take a
   screenshot of the screen this sits next to, with a browser tool such as
   Playwright for web.

2. **Borrow before you invent.** Find the closest screen that already works this
   way (a dialog, a list with a detail pane, a settings row) and reuse its layout
   and components. Look in the project's component library or Storybook. A new
   pattern needs a reason a person would agree with.

3. **Every state**, written down, each with what the person sees and can do:

   | State | Ask |
   | --- | --- |
   | Empty | the first visit: what it is for, and the first action |
   | Loading | longer than a moment: a quiet placeholder; nothing spins while idle |
   | Normal | a realistic amount of realistic data |
   | A lot | 500 rows, a 90-character name, a deep path |
   | Error | what happened and what to do now (`ui-copy`) |
   | Offline, signed out, no permission | what still works |
   | Narrow window or phone, large text (200% zoom) | what wraps, truncates or scrolls |

4. **How it behaves.**
   - **Keyboard:** every action reachable without a pointer, in a sensible focus
     order; where focus goes when it opens and when it closes. A shortcut only
     for what people do often, checked against the existing ones.
   - **Screen readers:** each control's role and accessible name.
   - **Pointer and touch:** targets at least 24×24 CSS px (WCAG 2.2), 44×44 on
     touch screens.
   - **Motion:** how it enters and leaves, with the project's durations; a
     reduced-motion version (`prefers-reduced-motion`); nothing moves while idle.
   - **Color:** only the design system's tokens; works in light and dark, and
     never uses color alone to carry meaning.
   - **Words:** every label, tooltip and error drafted with `ui-copy`, in the
     project's glossary words.
   - **Platforms:** what differs between browsers, operating systems or form
     factors.

5. **Mock it.** Pick the cheapest form that answers the open questions:
   - a text sketch in the chat, for structure;
   - a single-file HTML prototype with the real tokens' values, for look and
     layout (open it and screenshot it);
   - the project's design tool (Figma, Penpot) when it uses one.

   Use made-up but realistic data. Show it to the user and iterate. With nobody
   to approve it (a background run), finish the write-up, mark it "not approved
   yet", and stop there.

6. **Write it down**, in the issue for one screen, or in the project's specs
   folder when it spans several screens or pull requests: the job, the states,
   the behavior, the mockup, and what was decided against.

## Done when

The user approved the mockup and the states. Then build it, with `design-system`
first if it needs a new token or component, and `design-review` on the result.
