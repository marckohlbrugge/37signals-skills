# Skills

Agent skills for Claude Code, Cursor, Codex and other agents, covering Rails, product design, and how agents hand work back. Install only the groups you want.

These are the skills I use in my own products, so this repo changes as my work does. I add, rewrite and remove skills over time, and the advice reflects what has held up in practice for me rather than a neutral survey of options. Pin a commit if you need things to stay put.

## The Skills

### Rails

General Rails practice for any team.

| Skill | What it covers | Invocation |
|---|---|---|
| [`rails-best-practices-core`](skills/rails-best-practices-core/SKILL.md) | Architecture, naming, modeling, routing, review priorities: the baseline for all Rails work | Automatic |
| [`rails-hotwire-realtime`](skills/rails-hotwire-realtime/SKILL.md) | Turbo Streams/Frames, morphing, Stimulus, ActionCable, presence, optimistic UI, web push | On demand |
| [`rails-jobs`](skills/rails-jobs/SKILL.md) | Active Job design, `_later`/`_now` conventions, Solid Queue, recurring tasks, retry policy | On demand |
| [`rails-migrations`](skills/rails-migrations/SKILL.md) | Safe schema changes, staged rollouts, script backfills, multi-DB/multi-adapter setups | On demand |
| [`rails-security-multitenancy`](skills/rails-security-multitenancy/SKILL.md) | Tenancy, Identity→Session→User auth, scoped lookups, SSRF, CSRF, rate limiting | On demand |
| [`rails-testing`](skills/rails-testing/SKILL.md) | Test design, Turbo/broadcast assertions, multi-tenant test wiring, flaky and slow suites | On demand |
| [`rails-webhooks`](skills/rails-webhooks/SKILL.md) | Outbox delivery, failure classification, delinquency circuit breakers, payload signing | On demand |

### 37signals

How 37signals and DHH write Rails, including the opinions other Rails developers may disagree with. Unofficial: based on their public code and writing, not endorsed by 37signals.

| Skill | What it covers | Invocation |
|---|---|---|
| [`37signals-style`](skills/37signals-style/SKILL.md) | Rich models over service objects, state as records, CRUD-only routing, no authorization or auth gems | Automatic |
| [`37signals-testing`](skills/37signals-testing/SKILL.md) | Minitest + fixtures only, their coverage budget, fixture patterns | On demand |
| [`dhh`](skills/dhh/SKILL.md) | Review code like DHH would: direct, opinionated, allergic to over-engineering | `/dhh` |

### Design

Product design judgment for building interfaces, many lessons drawn from how Linear's design team works. Each says whether it's **foundational** (decide while first building, expensive to change later) or **polish** (apply in a later pass).

| Skill | What it covers | Invocation |
|---|---|---|
| [`design-challenge-request`](skills/design-challenge-request/SKILL.md) | Before designing a request: restate the problem, find the need, argue against building it | Automatic |
| [`design-product-opinions`](skills/design-product-opinions/SKILL.md) | Encode an opinion about how the product should be used: friction as steering, input sizes, tone | Automatic |
| [`design-instant-feel`](skills/design-instant-feel/SKILL.md) | No spinners on common actions, optimistic updates, preloading on intent, latency budgets | Automatic |
| [`design-derived-themes`](skills/design-derived-themes/SKILL.md) | Derive every color token from three inputs: accent, background, contrast | Automatic |
| [`design-agent-surfaces`](skills/design-agent-surfaces/SKILL.md) | UI for AI agents in a product: sessions, status, accept/undo, reviewing generated work | Automatic |
| [`design-quiet-chrome`](skills/design-quiet-chrome/SKILL.md) | Keep sidebar, tabs, headers and icons quieter than the content | Automatic |
| [`design-color-on-color`](skills/design-color-on-color/SKILL.md) | Shade a known background color instead of mixing in black or white | Automatic |
| [`design-tooltips`](skills/design-tooltips/SKILL.md) | Which controls get tooltips, label vs detail delays, the warm group, state vs intent icons | Automatic |
| [`design-menus-and-pickers`](skills/design-menus-and-pickers/SKILL.md) | Menus opening from their trigger, safe triangles, keyboard-first pickers that don't reorder | Automatic |
| [`design-purposeful-motion`](skills/design-purposeful-motion/SKILL.md) | Animate only when motion answers a question; keep the rest still | Automatic |

### Workflow

How I like agents to hand work back to me.

| Skill | What it covers | Invocation |
|---|---|---|
| [`pr-screenshots`](skills/pr-screenshots/SKILL.md) | Before/after screenshots of UI changes in the PR description, cropped and captioned, so reviewers don't have to run the app | Automatic |

### X

Read a post or a profile, and search X. x.com blocks ordinary fetches.

| Skill | What it covers | Invocation |
|---|---|---|
| [`search-x`](skills/search-x/SKILL.md) | One post or profile via the public FixTweet API, and search, accounts, and threads through the Grok CLI | Automatic |

"On demand" skills are marked `disable-model-invocation: true` so they don't bloat every request: invoke them explicitly (e.g. as a slash command) or let the core skill point to them. "Automatic" skills load when the agent sees a matching task.

## Installation

The quickest way, for Claude Code, Cursor, Codex and other agents:

```bash
npx skills add marckohlbrugge/skills                         # pick from the list
npx skills add marckohlbrugge/skills --skill pr-screenshots  # one skill
```

Every skill also has a page on [marc.md](https://marc.md) with a one-line install. Or copy the files yourself:

Skills share a prefix per group (`rails-*`, `37signals-*` plus `dhh`, `design-*`, `pr-*`, `search-x`), so you can install one group at a time.

### Claude Code

```bash
git clone https://github.com/marckohlbrugge/skills.git marc-skills

# Everything, for all projects
cp -R marc-skills/skills/* ~/.claude/skills/

# Or one group
cp -R marc-skills/skills/design-* ~/.claude/skills/
cp -R marc-skills/skills/rails-* marc-skills/skills/37signals-* marc-skills/skills/dhh ~/.claude/skills/

# Or per project
cp -R marc-skills/skills/rails-* your-app/.claude/skills/
```

### Cursor

```bash
cp -R marc-skills/skills/rails-* your-app/.cursor/skills/
```

### Codex

```bash
mkdir -p ~/.agents/skills
cp -R marc-skills/skills/* ~/.agents/skills/
```

Codex can invoke skills explicitly with `$skill-name` (for example, `$dhh`) or automatically when a task matches the skill description. Restart Codex if the new skills do not appear.

### Other agents

Each skill is a plain `SKILL.md` with YAML frontmatter ([Agent Skills format](https://agentskills.io)). Most SKILL.md-compatible tools can load them as-is, or paste the contents into your system prompt / rules file.

### Staying up to date

Clone the repo somewhere permanent and symlink instead of copying:

```bash
ln -s "$(pwd)/marc-skills/skills/"* ~/.claude/skills/
```

Then `git pull` to get updates. Symlinks only cover the skills that existed when you ran `ln`, so run it again after pulling to pick up new ones.

### Upgrading from 37signals-skills

This repo used to be called 37signals-skills. Existing skill names haven't changed, so copies and symlinks keep working. What changed: the opinionated half of `rails-best-practices-core` moved to `37signals-style`, and the Minitest/fixtures rules in `rails-testing` moved to `37signals-testing`. To keep the old behavior, install those two as well:

```bash
cp -R marc-skills/skills/37signals-* ~/.claude/skills/
```

## Reference Guide

[`guides/37signals/`](guides/37signals/) holds a long-form reference on how 37signals builds Rails apps (~35 topics, from 265 Fizzy pull requests). The Rails and 37signals skills are distilled from it; read it when you want the reasoning and examples behind a rule.

## Caveats

These skills were written with a lot of help from Claude, and they may contain mistakes. Treat them as a strong starting point and check them against your own app.

## Acknowledgements

Most of what's in here started with someone else being generous enough to show how they work. I took those ideas, tried them in my own products, and tweaked, trimmed and sometimes changed them until they fit. The good parts are theirs; any mistakes or odd choices in the adaptation are mine. Thank you, in particular:

- **[37signals](https://37signals.com)** for open-sourcing Campfire and Fizzy, PR reviews and all, and for decades of writing openly about how they build software. The Rails and 37signals skills and the guide come from that.
- **[Linear](https://linear.app)**'s design team for talking so openly about how they design and build Linear. The `design-*` skills draw on those lessons.

## Contributing

This is an opinionated collection of the skills I use myself, so I'm not accepting pull requests that add new skills or change the advice in existing ones.

- **Fixes are welcome:** typos, broken links, wrong code examples, factual errors about a source. Open a pull request.
- **Suggestions are welcome as [issues](https://github.com/marckohlbrugge/skills/issues):** a new skill, a rule you think is wrong, a pattern I'm missing. I try suggestions on my own projects first and only add what works there, so it may take a while, and some won't make it in.

## Disclaimer

This is an unofficial project, not affiliated with or endorsed by 37signals or Linear.

## License

Code examples extracted from Fizzy are licensed under the [O'Saasy License](https://osaasy.dev). All analysis, commentary, skills, and original content in this repo is licensed under MIT.
