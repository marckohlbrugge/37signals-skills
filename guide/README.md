# The 37signals Rails Guide

A long-form reference covering ~35 topics, extracted from analyzing 265 pull requests in 37signals' Fizzy codebase: not just the final code, but the reviews, trade-offs, and iterations that led to it. The `rails-*`, `37signals-*` and `dhh` skills in this repo are distilled from it.

> **Unofficial.** Based on 37signals' public code and discussions, not affiliated with or endorsed by 37signals.

## Topics

**Core Rails:** [Routing](routing.md) · [Controllers](controllers.md) · [Models](models.md) · [Views](views.md)

**Frontend:** [Hotwire](hotwire.md) · [Stimulus](stimulus.md) · [CSS](css.md) · [Accessibility](accessibility.md) · [Mobile](mobile.md)

**Backend:** [Authentication](authentication.md) · [Multi-Tenancy](multi-tenancy.md) · [Database](database.md) · [Background Jobs](background-jobs.md) · [Caching](caching.md) · [Performance](performance.md)

**Real-time & Communication:** [ActionCable](actioncable.md) · [Notifications](notifications.md) · [Email](email.md)

**Features:** [Webhooks](webhooks.md) · [Workflows](workflows.md) · [Watching](watching.md) · [Filtering](filtering.md) · [AI/LLM Integration](ai-llm.md)

**Rails Components:** [Active Storage](active-storage.md) · [Action Text](action-text.md)

**Infrastructure & Testing:** [Security Checklist](security-checklist.md) · [Testing](testing.md) · [Configuration](configuration.md) · [Observability](observability.md)

**Philosophy & People:** [Development Philosophy](development-philosophy.md) · [What They Avoid](what-they-avoid.md) · [DHH](dhh.md) · [Jason Zimdars](jason-zimdars.md) · [Jorge Manrubia](jorge-manrubia.md)

## The 37signals Way in Eight Lines

1. **Rich domain models** over service objects
2. **CRUD controllers** over custom actions
3. **Concerns** for horizontal code sharing
4. **Records as state** over boolean columns
5. **Database-backed everything** (no Redis)
6. **Build it yourself** before reaching for gems
7. **Ship to learn** - prototype quality is valid
8. **Vanilla Rails is plenty** - maximize what Rails gives you

## Caveats

This guide was largely produced by an LLM (Claude Code, over iterative deep-dive research sessions) analyzing source code, PR descriptions, and code snippets. There may be hallucinations or inaccuracies. Verify against the actual implementations.

Code examples extracted from Fizzy are licensed under the [O'Saasy License](https://osaasy.dev).

## Thanks

- **[37signals](https://37signals.com)** for open-sourcing their codebases
- **[Rob Zolkos](https://www.zolkos.com/2025/12/10/fizzys-pull-requests)** for identifying and cataloging the most educational PRs

## Further Reading

- [Fizzy Source Code](https://github.com/basecamp/fizzy) - The official Fizzy repository with full git history
- [Campfire Source Code](https://github.com/basecamp/once-campfire) - 37signals' open-source chat application, another reference implementation
- [Fizzy's Pull Requests: Who Built What and How](https://www.zolkos.com/2025/12/10/fizzys-pull-requests) - Curated PR sequences organized by topic
- [Fizzy JS Patterns](https://www.driftingruby.com/episodes/fizzy-js-patterns) - Drifting Ruby episode analyzing JavaScript patterns in Fizzy
- [Read The Friendly Source Code](https://beautifulruby.com/code/fizzy) - Beautiful Ruby code review covering architecture and security observations
- [Writebook by ONCE](https://igor.works/blog/writebook-by-once) - Code walkthrough of another 37signals open-source project
- [On Writing Software Well](https://www.youtube.com/playlist?list=PL9wALaIpe0Py6E_oHCgTrD6FvFETwJLlx) - DHH's screencast series on software development practices
