# Skills Library

Pre-built Claude Code skills from [The AI Accelerator+](https://theaiaccelerator.com) bundle.

## Install

```bash
curl -fsSL https://skills.theaiaccelerator.com/install | bash
```

Installs to `~/.claude/skills/` (flat). Existing skills directory is backed up first.

To install elsewhere:

```bash
CLAUDE_SKILLS_DIR=/some/other/path bash <(curl -fsSL https://skills.theaiaccelerator.com/install)
```

The repo is organized into category folders for readability. The installer flattens all skills to the top level of your skills directory so Claude Code picks them up directly.

## What's inside (30 skills)

### [workflow/](./workflow) — API helpers (5)
| Skill | What it does |
|---|---|
| [ghl-helper](./workflow/ghl-helper) | GoHighLevel API (sub-accounts, contacts, opportunities, webhooks) |
| [notion-helper](./workflow/notion-helper) | Notion API (database queries, page creation, block manipulation) |
| [clickup-helper](./workflow/clickup-helper) | ClickUp API (tasks, lists, custom fields, time tracking) |
| [gog](./workflow/gog) | Google Workspace CLI (Gmail, Calendar, Drive, Sheets, Docs) |
| [compliance-check](./workflow/compliance-check) | Marketing-compliance check before launch |

### [browser/](./browser) — Browser + scraping (3)
| Skill | What it does |
|---|---|
| [agent-browser-clawdbot](./browser/agent-browser-clawdbot) | Headless browser automation with accessibility-tree snapshots |
| [browser-use](./browser/browser-use) | Cloud browser sessions with persisted login profiles |
| [crawlee](./browser/crawlee) | Web scraping + crawling via Apify's Crawlee |

### [code/](./code) — Code patterns (3)
| Skill | What it does |
|---|---|
| [typescript-ai-patterns](./code/typescript-ai-patterns) | Anthropic SDK, streaming, Zod structured output, retries, tool use |
| [python-ai-patterns](./code/python-ai-patterns) | Anthropic SDK, async, Pydantic structured output, retry decorator |
| [sql-patterns](./code/sql-patterns) | CTEs, window functions, JSON columns, date math, pgvector |

### [content/](./content) — Content (6)
| Skill | What it does |
|---|---|
| [linkedin-post](./content/linkedin-post) | LinkedIn post structure, hooks, paragraph rhythm |
| [twitter-thread](./content/twitter-thread) | Twitter/X thread structure, hooks, per-tweet budget |
| [caption-generator](./content/caption-generator) | IG / TikTok caption format |
| [content-multiplier](./content/content-multiplier) | One source → multiple platform formats |
| [ad-copy-rules](./content/ad-copy-rules) | Meta + Google ad copy constraints, character limits |
| [video-transcriber](./content/video-transcriber) | Local Whisper transcription for TikTok / IG / YouTube |

### [memory/](./memory) — Memory + operator patterns (5)
| Skill | What it does |
|---|---|
| [daily-log-update](./memory/daily-log-update) | Append entries to today's daily log file |
| [decision-journal](./memory/decision-journal) | Create decision entries with Context, Options, Review Date |
| [weekly-report](./memory/weekly-report) | Generate weekly review with What Shipped / Top Priority |
| [proactive-agent](./memory/proactive-agent) | Memory architecture + reverse-prompting + self-healing |
| [self-improving-agent](./memory/self-improving-agent) | Captures learnings, errors, corrections |

### [sales/](./sales) — Sales + delivery (8)
| Skill | What it does |
|---|---|
| [email-cadence](./sales/email-cadence) | 5-touch outreach cadence (Day 0/3/7/14/21) |
| [linkedin-research](./sales/linkedin-research) | Pre-call LinkedIn profile + company research |
| [proposal-template-fill](./sales/proposal-template-fill) | Fill proposal template from discovery notes |
| [proposal-from-discovery](./sales/proposal-from-discovery) | Generate proposal v1 from discovery transcript |
| [enrich-and-draft](./sales/enrich-and-draft) | Enrich lead data + draft personalized first-touch |
| [onboard-client](./sales/onboard-client) | Client onboarding sequence (welcome, intake, kickoff) |
| [process-mapping](./sales/process-mapping) | Map current workflow → automation candidates |
| [time-cost-calculator](./sales/time-cost-calculator) | Estimate dollar value of recovered hours |

## Each skill

One directory with `SKILL.md` plus any supporting files (scripts, references, assets). All markdown. All inspectable, editable, forkable.

## Customizing

Skills are markdown. Open the `SKILL.md` and change anything that doesn't match how you work.

Disable a skill by moving it to `~/.claude/skills/_disabled/`. The underscore prefix means Claude Code won't load it.

## Update

```bash
cd ~/.claude/skills && rm -rf * && bash <(curl -fsSL https://skills.theaiaccelerator.com/install)
```

The repo is restructured, so the safest update is a re-install (which backs up your current dir).

## License

MIT.
