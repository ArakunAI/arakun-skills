---
name: design-system
description: Use when adding or changing a design token (color, spacing, size, radius, font, duration) or a reusable UI component, or when a view needs a value the design system doesn't have yet.
---

# design-system: tokens and components

The design system is where every screen takes its colors, sizes and building
blocks from. A change here changes every screen that uses it, so it gets more
care than a change to one view.

## Find it first

Locate the project's design system before changing anything: a tokens file
(CSS custom properties, `tokens.json`, a Tailwind config, a theme module), a
component folder, a Storybook or gallery page. Read how existing tokens are
named and grouped, and follow that.

## Before adding anything

- **Does it exist?** Search the tokens and components. Most "missing" tokens are
  an existing one under another name.
- **Is it a pattern?** A token or component is for something used in two places
  or more, or certain to be. A one-off belongs in its view, built from existing
  tokens.
- Never add an exception to a design lint to get around it.

## A token

1. **Name it for its role**, not its value: `text-muted`, `border-strong`,
   `surface-hover`, not `gray-400` or `blue`.
2. **Give it a value in every theme** the project has (light, dark, high
   contrast).
3. **Contrast** (WCAG 2.2 AA): text at least 4.5:1 against every surface it sits
   on; large text, icons and control borders at least 3:1. Check each pair you
   introduce, in each theme.
4. **Durations and easings** go with the motion tokens, named for what they are
   for (`duration-enter`), with a reduced-motion value.
5. If a lint should now catch a hand-written version of the value, teach it,
   with a test.

## A component

1. Build it from tokens only.
2. **Accessible by default.** It sets its own role and requires its accessible
   name as a parameter, so a caller can't forget it. It works with the keyboard
   alone.
3. **States:** default, hover, pressed, focused (a visible focus ring), disabled,
   and loading or error if it does work. Each state looks different, and not by
   color alone.
4. **Size:** a pointer target at least 24×24 px, 44×44 on touch.
5. **Text** comes from the caller, already translated; the component writes no
   prose of its own.
6. **Show it** in the project's gallery or Storybook, with each state, in each
   theme.
7. **Use it.** Replace the copies it was extracted from in the same pull
   request, or open an issue for them.

## Check

Run the project's tests and lints for the design system, then the
`design-review` pass on the gallery and on two real screens that use the token
or component, in light and dark. A change to the design rules themselves goes
in the project's contributor docs (`docs` skill).

## Done when

The token or component exists in every theme, passes contrast, shows every
state in the gallery, and at least one real screen uses it.
