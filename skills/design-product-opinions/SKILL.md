---
name: design-product-opinions
description: "Foundational: apply while planning or first building a page or feature, because these choices are expensive to change later. Have an opinion about how people should use the product, and let the UI guide them toward it instead of offering every option equally: make the intended path easy and the discouraged one possible but harder (e.g. a rare field behind a submenu), size input boxes for the length of text you want, skip templates, add a scannable status, and match the product's tone (work tool vs playful) to what it is used for. Use when adding a field, form, setting, input, composer, status or feature request to a product; when a user asks for a field 'because people asked for it'; when deciding what shows by default; or when choosing how playful or serious an interface should be."
---

# Product opinions in the UI

**When:** upfront. These decisions shape the whole feature (what's visible, how big inputs are, the tone), so settle them before building. Polish comes later from the polish skills (`design-menus-and-pickers`, `design-purposeful-motion`, `design-tooltips`).

A tool doesn't only record work, it decides how the work gets done. Where a field lives and how big a box is change behavior more than any guideline. Decide what you believe good use looks like, then make that path the easy one. (Lessons from Linear's design team.)

## The rule: have an opinion, then encode it

Each product needs its own answer to "how should people work here?" Write it down for the feature at hand, then let defaults, visibility, sizes and friction carry it. The specific opinions differ per product; having one doesn't. If you don't know the product's opinion on something, ask rather than defaulting to "show every option".

## Friction as a steering wheel

- **Make the intended path easy and the discouraged path possible but slower.** Linear believes most issues shouldn't have due dates, so the field exists but lives in a submenu, and only shows on the issue once set. People who need it find it; nobody is nudged into dating everything.
- **Show a field when it has a value, not when it's empty.** Empty optional fields on every record read as a to-do list.
- **Requests are input, not specs.** Talk to users a lot, and still hold a point of view. "Many people asked" is a reason to understand the underlying need, then serve it in a way that fits the product's opinion, not to add the field as asked. Example: Linear refused multiple assignees because they believe one person should own each issue; that's their opinion, not a universal rule.

## The box shapes the writing

- People write to fit the container. A one-line, comment-sized input gets a short update; a full-page editor gets an essay. Email gets long because the box is tall; chat stays short because the box is small.
- Pick the size for the text you *want* (status updates read by many people: short, comment-sized), and let it grow on typing rather than starting big.
- **Skip templates when you want signal.** A template invites filling in blanks with filler. Ask only for what the system can't already derive (counts, progress, dates come from data).
- **Add a one-tap summary for people scanning many items:** a health/status picker (on track, at risk, off track) lets a reader of hundreds of items see where to look first.

## Tone follows use

- Decide first whether it's a work tool or a delight product. A habit tracker benefits from sounds, feedback and a growing visual reward for a checkbox; an issue tracker that exploded on every issue would be unbearable.
- A serious tool can still hide **small, earned moments of fun** in places that don't interrupt work. Linear shows a snake game on an empty inbox (only after clearing 5+ items), and made it hard so you lose quickly and get back to work.

## Ship quality, not dates

Nobody is waiting for a feature on a date. Prefer shipping later and nice to use over on time and half-baked, and treat fixing small existing papercuts as being as important as building new things.

## Checklist

- [ ] The product's opinion on how this should be used is stated (or asked for)
- [ ] Each new field: default-visible, hidden-until-set, or not at all? Justified by that opinion and what most items need.
- [ ] Input height matches the intended length of what people write
- [ ] No template where free text + derived data would do
- [ ] Lists of many items have a glanceable status
- [ ] Any playful touch sits outside the main work path and ends quickly
