# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

Marc Köhlbrugge's agent skills, in groups: general Rails, 37signals-style Rails, product design, and workflow. It began as a 37signals-only repo, which is why the 37signals guide lives here too.

- `skills/` - Installable agent skills (one folder per skill, each containing a `SKILL.md` with YAML frontmatter). These are the primary deliverable.
- `guides/37signals/` - Long-form markdown reference extracted from analyzing 37signals' Fizzy and Campfire codebases and their pull requests.

- `site/` - The marc.md website, generated from `skills/*/SKILL.md` and the README's skill tables by `site/build.rb` (`cd site && bundle exec ruby build.rb`, output in `_site/`). The build needs ImageMagick; it draws each page's share image into `_site/og/`. GitHub Actions builds and deploys it to GitHub Pages on every push to `main`. A skill's short summary on the site comes from its README table row, so keep that row up to date.

## Structure

- `README.md` - Main entry point: skill catalog per group, installation instructions, guide table of contents
- `skills/<name>/SKILL.md` - Agent skills; frontmatter has `name`, `description`, and optionally `disable-model-invocation`
- `guides/37signals/README.md` - Guide index, caveats and further reading
- `guides/37signals/*.md` - 37signals topic reference files (e.g. `guides/37signals/controllers.md`, `guides/37signals/models.md`)

## Skill Groups

The folder stays flat (existing installs copy or symlink `skills/*`); groups are name prefixes:

- `rails-*` - Rails practice most Rails developers would accept. No house opinions here.
- `37signals-*` and `dhh` - How 37signals writes Rails, including the parts others disagree with (no service objects, Minitest + fixtures only, no auth gems). Keep these clearly attributed and sourced from their public code and writing.
- `design-*` - Product and interface design judgment. Each says whether it's foundational (upfront) or polish (later pass).
- `pr-*` - Workflow: how agents hand work back in pull requests. Keep them free of any one person's setup (bot accounts, private tools, specific trackers beyond optional examples).
- `search-x` - Look up posts, accounts, and threads on X. No personal CLIs. One post or profile is a curl to the public FixTweet API. Search goes through the Grok CLI.

When a rule could go either way, ask: would a typical Rails team on RSpec + Pundit + service objects object to it? If yes, it belongs in `37signals-*`.

Never rename an existing skill: installs and slash commands depend on the name.

## Content Guidelines

When editing or adding content:
- Focus on transferable patterns, not app-specific business logic
- Keep skills terse and rule-based; they are loaded into agent context, so every line must earn its place
- Only reference skills that exist in this repo
- When a pattern is added to a Rails or 37signals skill, check whether the corresponding `guides/37signals/` topic file needs it too (and vice versa)
- Include code examples licensed under the O'Saasy License
- Link PR references to actual GitHub PRs when available
- Maintain the existing markdown structure and style
