---
name: onboard-client
description: Run the full onboarding sequence for a newly signed client — welcome email, kickoff doc, reporting cadence, expectation alerts
inputs: data/clients.csv, templates/kickoff-doc.md, master CLAUDE.md, agents/operations/CLAUDE.md
outputs: onboarding-output/[client-slug]/welcome-email.md, kickoff-doc.md, reporting-schedule.md, expectations.md
---

# Skill: Onboard Client

## What this does

When a new client signs, this skill spins up the full onboarding artifact set in one pass. Welcome email drafted. Kickoff doc filled with their data. Reporting cadence scheduled. Expectation alerts configured.

Marcus (Ops Lead) reviews everything before it goes out.

## When to run

Run when:
- A new client appears in `data/clients.csv` with status `signed`
- The team triggers it manually for a client signed via a non-standard channel

## Steps

### 1. Read the inputs
- Master `CLAUDE.md` (services, delivery model, team)
- `agents/operations/CLAUDE.md` (lifecycle stages, voice rules)
- `data/clients.csv` — find the new client (status = `signed`, no onboarding date logged)
- `templates/kickoff-doc.md` (canonical kickoff template)

### 2. Determine engagement type
From the client row, identify:
- **Engagement:** Audit / Retainer / Fractional CMO
- **Industry:** affects which case studies and benchmarks we cite
- **Revenue band:** affects pacing and scope language
- **Primary contact:** who the welcome email addresses
- **Start date:** kickoff is scheduled within 5 business days of signing

### 3. Generate `welcome-email.md`

Structure:
- **Subject:** "Welcome to Crane & Vale — kickoff [date]" (specific date, not "soon")
- **From:** Marcus Liu
- **Greeting:** First name only
- **Paragraph 1:** Confirm engagement type, kickoff date/time, deposit received status
- **Paragraph 2:** What to expect in the first week (concrete, day-by-day)
- **Paragraph 3:** What we need from them before kickoff (3 specific items max — usually: access to analytics, CRM, recent metrics)
- **Sign-off:** Marcus + reply-to expectation ("Reply to this thread with anything between now and Monday")

Voice rules: Marcus's tone (warm but efficient). No jargon. No "we're so excited!" filler.

### 4. Generate `kickoff-doc.md`

Use `templates/kickoff-doc.md` as the skeleton. Fill in:
- Client name, engagement type, dates, primary contact
- Scope summary pulled from the client row
- 3 KPIs (locked at scope — pull from client row)
- Team assignment (from master CLAUDE.md, route by engagement type):
  - Audit → Maya leads, Sam supports
  - Retainer → Sam leads, Priya supports
  - Fractional CMO → Maya owns
- Deliverable schedule tied to the start date

### 5. Generate `reporting-schedule.md`

Based on engagement type:
- **Audit:** kickoff (day 1), midpoint (day 7), final readout (day 14). No weekly reports.
- **Retainer:** weekly Friday EOD report. Bi-weekly working session. Monthly exec summary.
- **Fractional CMO:** weekly leadership sync. Monthly board update.

Include exact dates for the first 4 weeks. After that, recurring rule.

### 6. Generate `expectations.md`

A short doc the client signs off on at kickoff. Sets:
- Comms channels (Slack channel name, email thread, async vs sync)
- Response time expectations (us: 24 hrs business days; them: 48 hrs for blockers)
- Out-of-scope language (what we will say no to without renegotiating)
- Escalation path (if a milestone slips, here's what happens)

### 7. Update `data/clients.csv`

Move the client from `signed` to `onboarding`. Log the onboarding date and the kickoff date.

### 8. Notify

Append a one-line summary to `onboarding-output/onboarding-log.md` so Marcus can see at a glance:

```
[YYYY-MM-DD HH:MM] [Client Name] onboarded. Engagement: [type]. Kickoff: [date]. Artifacts: 4. Status: ready for Marcus review.
```

## Quality checks before output

- [ ] Welcome email passes voice rules (no filler, no jargon, no "we're so excited")
- [ ] Kickoff doc has 3 KPIs filled in (not placeholders)
- [ ] Reporting schedule has exact dates for first 4 weeks
- [ ] Expectations doc has explicit response time SLAs
- [ ] `clients.csv` updated with new status

## What success looks like

Marcus opens the output directory and can send everything to the client in 5 minutes of review. If he rewrites more than 1 of 4 artifacts, the skill needs tuning.
