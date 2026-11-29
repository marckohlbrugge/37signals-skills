---
name: design-purposeful-motion
description: "Polish: apply in a polish or review pass on existing UI, not while first designing a page; a first build only needs the basics right. Decide what to animate and, more importantly, what not to: animate only when motion explains something (where a dragged item went, that a state changed, where a menu came from), keep everything else still so the meaningful motion stands out. Use when doing a polish pass on motion, when asked to add transitions or micro-interactions, when reviewing an interface that feels busy or slow, or when someone asks to 'add some animation' or 'make it feel alive'."
---

# Purposeful motion

**When:** polish. A first build needs no animation beyond what the components already do. Add and tune motion in a polish pass, using this skill to decide what earns it.

If everything animates, the UI turns into a Christmas tree and nothing stands out. Pick the few elements where motion carries meaning; leave the rest instant. Knowing what *not* to animate matters more than the animations themselves. This skill is about the choice, not the recipes (durations, easing, springs).

## Animate when motion answers a question

- **Where did it go?** Dragging an issue into another status column: the card settling into the bucket confirms the move and shows where it landed.
- **Did my action work / what changed?** A sidebar toggle icon morphing between open and closed, a check filling in.
- **Where did this come from?** Menus and popovers growing out of their trigger (see `design-menus-and-pickers`).
- **What's live?** Other people's changes arriving: a brief highlight, not a bounce.

## Don't animate

- Navigation between pages, list rendering, data loading in, hover color changes beyond a fast fade, anything the user does dozens of times an hour.
- Anything that delays the result: in a fast tool, a 300ms transition on every action makes it feel slow. Speed beats flourish.
- Decoration with no question to answer ("it'd be cool if this moved").

## Small details worth the time

Teams like Linear spend 30–60 minutes perfecting a single small animation (speed, easing, direction). Most users notice one or two of these, and the sum makes the product feel cared for. So when you do animate, tune it; don't ship the first default.

## Check

- [ ] For each animation, name the question it answers. None → remove it.
- [ ] Frequent actions are instant
- [ ] Direction of motion matches spatial origin
- [ ] `prefers-reduced-motion` respected
