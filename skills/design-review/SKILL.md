---
name: design-review
description: Use when checking how a UI change or screen looks and behaves - visual QA, polish, accessibility, "it looks off" - on the running app or screenshots, before a pull request is ready or when reviewing someone's UI change.
---

# design-review: look at it like a person will

Review what is drawn, not the code. Every finding names the screen, where on it,
what is wrong, and the token or component that fixes it.

## Get the pictures

Run the app the way the project does (its README, a dev server, Storybook) and
capture, with a browser tool such as Playwright for web or the platform's
screenshot tool:

- before and after, at the default size;
- light and dark, and high contrast if the project supports it;
- a narrow window or phone width, and a wide one; 200% zoom for web;
- each state the change touches: empty, loading, error, a lot of data;
- for an interaction, the frames that matter or a short recording.

Open every image and look at it yourself. Then run the project's automated
checks if it has them: visual regression, `axe` or Lighthouse accessibility,
a design lint.

## Look for, in this order

1. **Hierarchy.** One thing is clearly first; the eye lands on the main action.
   Text sizes come from the type scale, not three sizes fighting.
2. **Alignment and rhythm.** Edges line up; spacing uses the system's steps and
   repeats; padding is even on all sides.
3. **Consistency.** It looks and behaves like its neighbors: the same button for
   the same job, the same dialog shape, the same empty state.
4. **Color.** Only tokens. The accent color only on the one primary or active
   thing. Status colors mean the same everywhere, and never carry meaning alone.
5. **Contrast** (WCAG 2.2 AA): body text 4.5:1 against its background, large text
   and icons and control borders 3:1, in light and dark.
6. **States.** None missing; none broken by long text, many items, a narrow
   window or large text. Hover, pressed, focused and disabled all look different.
7. **Motion.** It enters and leaves the same way, with the project's durations;
   reduced motion is respected; nothing loops while idle.
8. **Access.** A visible focus ring on every control; the keyboard reaches
   everything in a sensible order; targets at least 24×24 px; screen-reader names
   make sense out of context.
9. **Words.** Short, the glossary's words, nothing truncated (`ui-copy`).

## Report

Most noticeable first, each with the screenshot it shows in:

```
Settings › Profile, the Save button (after-dark.png): the label is #6b6b6b on
#1e1e1e, 3.1:1. Use the text-muted token, which gives 5.2:1.
```

Fix what you own. On someone else's pull request, post the findings only when
the user asks. Put the final before and after screenshots in the pull request,
with nothing private in the picture.

## Done when

Every finding is fixed or listed with a reason, and you looked at every state
in both color schemes.
