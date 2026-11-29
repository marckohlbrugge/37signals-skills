# Skills

Agent skills for Claude Code, Cursor, Codex and other agents: Rails, the 37signals way of writing Rails, and product design.

This repo started as **37signals-skills**: skills and a reference guide that teach AI coding assistants to write Rails the way 37signals does, extracted from Fizzy, Campfire, and 100+ of DHH's code reviews. That's all still here. It now also holds more general Rails skills and design skills. Install only the groups you want.

These are the skills I use in my own products, so this repo changes as my work does. I add, rewrite and remove skills over time, and the advice reflects what has held up in practice for me rather than a neutral survey of options. Pin a commit if you need things to stay put.

> **Unofficial.** The 37signals skills and guide are a community project based on 37signals' public code and discussions, not affiliated with or endorsed by 37signals.

## The Skills

### Rails

General Rails practice. Started from 37signals' code, with the parts that are a matter of taste moved to the 37signals group.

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

The opinions other Rails developers may disagree with: how 37signals and DHH write Rails.

| Skill | What it covers | Invocation |
|---|---|---|
| [`37signals-style`](skills/37signals-style/SKILL.md) | Rich models over service objects, state as records, CRUD-only routing, no authorization or auth gems | Automatic |
| [`37signals-testing`](skills/37signals-testing/SKILL.md) | Minitest + fixtures only, their coverage budget, fixture patterns | On demand |
| [`dhh`](skills/dhh/SKILL.md) | Review code like DHH would: direct, opinionated, allergic to over-engineering | `/dhh` |

### Design

Product design judgment for building interfaces, many lessons drawn from how Linear's design team works. Each says whether it's **foundational** (decide while first building, expensive to change later) or **polish** (apply in a later pass).

| Skill | What it covers | Invocation |
|---|---|---|
| [`design-product-opinions`](skills/design-product-opinions/SKILL.md) | Encode an opinion about how the product should be used: friction as steering, input sizes, tone | Automatic |
| [`design-instant-feel`](skills/design-instant-feel/SKILL.md) | No spinners on common actions, optimistic updates, preloading on intent, latency budgets | Automatic |
| [`design-derived-themes`](skills/design-derived-themes/SKILL.md) | Derive every color token from three inputs: accent, background, contrast | Automatic |
| [`design-agent-surfaces`](skills/design-agent-surfaces/SKILL.md) | UI for AI agents in a product: sessions, status, accept/undo, reviewing generated work | Automatic |
| [`design-color-on-color`](skills/design-color-on-color/SKILL.md) | Shade a known background color instead of mixing in black or white | Automatic |
| [`design-tooltips`](skills/design-tooltips/SKILL.md) | Which controls get tooltips, label vs detail delays, the warm group, state vs intent icons | Automatic |
| [`design-menus-and-pickers`](skills/design-menus-and-pickers/SKILL.md) | Menus opening from their trigger, safe triangles, keyboard-first pickers that don't reorder | Automatic |
| [`design-purposeful-motion`](skills/design-purposeful-motion/SKILL.md) | Animate only when motion answers a question; keep the rest still | Automatic |

"On demand" skills are marked `disable-model-invocation: true` so they don't bloat every request: invoke them explicitly (e.g. as a slash command) or let the core skill point to them. "Automatic" skills load when the agent sees a matching task.

## Installation

Skills share a prefix per group (`rails-*`, `37signals-*` plus `dhh`, `design-*`), so you can install one group at a time.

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

Existing skill names haven't changed, so copies and symlinks keep working. What changed: the opinionated half of `rails-best-practices-core` moved to `37signals-style`, and the Minitest/fixtures rules in `rails-testing` moved to `37signals-testing`. To keep the old behavior, install those two as well:

```bash
cp -R marc-skills/skills/37signals-* ~/.claude/skills/
```

## The 37signals Guide

The Rails and 37signals skills are distilled from a longer-form reference covering ~35 topics, kept in [`guide/`](guide/). It was extracted from analyzing 265 pull requests in 37signals' Fizzy codebase — not just the final code, but the reviews, trade-offs, and iterations that led to it.

**Core Rails:** [Routing](guide/routing.md) · [Controllers](guide/controllers.md) · [Models](guide/models.md) · [Views](guide/views.md)

**Frontend:** [Hotwire](guide/hotwire.md) · [Stimulus](guide/stimulus.md) · [CSS](guide/css.md) · [Accessibility](guide/accessibility.md) · [Mobile](guide/mobile.md)

**Backend:** [Authentication](guide/authentication.md) · [Multi-Tenancy](guide/multi-tenancy.md) · [Database](guide/database.md) · [Background Jobs](guide/background-jobs.md) · [Caching](guide/caching.md) · [Performance](guide/performance.md)

**Real-time & Communication:** [ActionCable](guide/actioncable.md) · [Notifications](guide/notifications.md) · [Email](guide/email.md)

**Features:** [Webhooks](guide/webhooks.md) · [Workflows](guide/workflows.md) · [Watching](guide/watching.md) · [Filtering](guide/filtering.md) · [AI/LLM Integration](guide/ai-llm.md)

**Rails Components:** [Active Storage](guide/active-storage.md) · [Action Text](guide/action-text.md)

**Infrastructure & Testing:** [Security Checklist](guide/security-checklist.md) · [Testing](guide/testing.md) · [Configuration](guide/configuration.md) · [Observability](guide/observability.md)

**Philosophy & People:** [Development Philosophy](guide/development-philosophy.md) · [What They Avoid](guide/what-they-avoid.md) · [DHH](guide/dhh.md) · [Jason Zimdars](guide/jason-zimdars.md) · [Jorge Manrubia](guide/jorge-manrubia.md)

## Quick Start: The 37signals Way

1. **Rich domain models** over service objects
2. **CRUD controllers** over custom actions
3. **Concerns** for horizontal code sharing
4. **Records as state** over boolean columns
5. **Database-backed everything** (no Redis)
6. **Build it yourself** before reaching for gems
7. **Ship to learn** - prototype quality is valid
8. **Vanilla Rails is plenty** - maximize what Rails gives you

## Important Caveats

**LLM-Generated Content**: The guide and the Rails skills were largely produced by an LLM (Claude) analyzing source code, PR descriptions, and code snippets. There may be hallucinations or inaccuracies. Take everything with a grain of salt and verify against actual implementations.

**Code License**: Code examples extracted from Fizzy are licensed under the [O'Saasy License](https://osaasy.dev). Please review that license before using code snippets in your projects.

## Acknowledgements

Most of what's in here started with someone else being generous enough to show how they work. I took those ideas, tried them in my own products, and tweaked, trimmed and sometimes changed them until they fit. The good parts are theirs; any mistakes or odd choices in the adaptation are mine. Thank you, in particular:

- **[37signals](https://37signals.com)** for open-sourcing Campfire and Fizzy, PR reviews and all, and for decades of writing openly about how they build software. The Rails and 37signals skills and the guide come from that.
- **[Linear](https://linear.app)**'s design team for talking so openly about how they design and build Linear. The `design-*` skills draw on those lessons.
- **[Rob Zolkos](https://www.zolkos.com/2025/12/10/fizzys-pull-requests)** for his work identifying and cataloging the most educational PRs
- **[Claude Code](https://claude.com/claude-code)** for creating this guide through iterative deep-dive research sessions

## Further Reading

- [Fizzy Source Code](https://github.com/basecamp/fizzy) - The official Fizzy repository with full git history
- [Campfire Source Code](https://github.com/basecamp/once-campfire) - 37signals' open-source chat application, another reference implementation
- [Fizzy's Pull Requests: Who Built What and How](https://www.zolkos.com/2025/12/10/fizzys-pull-requests) - Curated PR sequences organized by topic
- [Fizzy JS Patterns](https://www.driftingruby.com/episodes/fizzy-js-patterns) - Drifting Ruby episode analyzing JavaScript patterns in Fizzy
- [Read The Friendly Source Code](https://beautifulruby.com/code/fizzy) - Beautiful Ruby code review covering architecture and security observations
- [Writebook by ONCE](https://igor.works/blog/writebook-by-once) - Code walkthrough of another 37signals open-source project
- [On Writing Software Well](https://www.youtube.com/playlist?list=PL9wALaIpe0Py6E_oHCgTrD6FvFETwJLlx) - DHH's screencast series on software development practices

## Contributing

This is an opinionated collection of the skills I use myself, so I'm not accepting pull requests that add new skills or change the advice in existing ones.

- **Fixes are welcome:** typos, broken links, wrong code examples, factual errors about 37signals' code. Open a pull request.
- **Suggestions are welcome as [issues](https://github.com/marckohlbrugge/skills/issues):** a new skill, a rule you think is wrong, a pattern I'm missing. I try suggestions on my own projects first and only add what works there, so it may take a while, and some won't make it in.

## Disclaimer

This is an unofficial project, not affiliated with or endorsed by 37signals or Linear. The 37signals material was created by analyzing their publicly available code and discussions.

## License

Code examples extracted from Fizzy are licensed under the [O'Saasy License](https://osaasy.dev). All analysis, commentary, skills, and original content in this repo is licensed under MIT.
