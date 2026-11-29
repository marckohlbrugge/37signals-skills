---
name: design-quiet-chrome
description: "Foundational: apply while planning or first building a page or app layout, because these choices are expensive to change later. Keep the app's frame (sidebar, top bar, tabs, headers, separators, icons) quieter than the content: dim the navigation, use fewer and smaller icons, fewer and softer separators, align everything to one grid, and keep the chrome neutral in color. Use when designing an app shell, sidebar, navigation, tab bar, header bar, list or detail layout, or when a UI feels noisy, busy, cluttered or heavy."
---

# Quiet chrome

**When:** upfront, when the app shell and page layout are decided. Tuning exact shades and sizes can wait for a polish pass.

The navigation, toolbars and dividers are around the work, not the work. When they compete with the content, everything feels noisy. Linear's 2024 and 2026 redesigns kept turning the frame down so the content leads. Related: `design-derived-themes`.

## Rules

- **Content is brightest.** The main area gets the strongest contrast; the sidebar sits a step dimmer (lower-contrast text and icons, slightly offset background). Linear dimmed its sidebar "a few notches" in 2026 for exactly this.
- **Fewer, smaller icons.** Use an icon only where it helps recognition (main nav, item types). No decorative icons next to every label; no colored background tiles behind icons. Keep icons a size smaller than the text they sit with.
- **Fewer separators, softer ones.** Spacing and alignment separate groups before lines do. Where a line is needed, use low contrast. Never box everything.
- **One grid.** Labels, icons and buttons in sidebar, tabs and headers align vertically and horizontally; misaligned chrome reads as noise even when nobody can say why.
- **Compact tabs and headers.** Tabs sized to their content (not full width), small icon/text; header bars consistent across views (same height, same slot for filters and display options).
- **Neutral color.** The accent is for state and action, not the frame (see `design-derived-themes`).
- **Density on purpose.** Pick a density for the product (work tools: fairly dense) and check it against a platform reference like Apple's sidebars and toolbars.
- **Removable chrome.** Back/forward, history and tabs should be easy to drop when the app runs in a plain browser instead of a desktop shell.

## Check

- [ ] Squint at a screenshot: the content, not the sidebar, is what you see first
- [ ] Every icon earns its place; none on colored tiles
- [ ] Separators: could spacing do it instead?
- [ ] Sidebar/tab/header elements line up on one grid
- [ ] Header bars identical in height and structure across views
