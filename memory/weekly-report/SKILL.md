---
name: weekly-report
description: Generate the Friday weekly client report from raw metrics, project updates, and engagement notes
inputs: data/clients.csv, master CLAUDE.md, templates/weekly-report.md
outputs: onboarding-output/[client-slug]/reports/[YYYY-MM-DD].md
---

# Skill: Weekly Report

## What this does

Generates the Friday EOD weekly report for an active retainer or Fractional CMO client. Pulls metrics, summarizes the week's work, flags risks, and drafts next-week priorities.

Marcus reviews and sends.

## When to run

Run every Friday at 12:00 PM ET for every client where:
- Engagement = Retainer or Fractional CMO
- Status = `active`

## Steps

### 1. Read the inputs
- Master `CLAUDE.md` (voice, services)
- `agents/operations/CLAUDE.md` (lifecycle, what to flag)
- `data/clients.csv` (active client list)
- `templates/weekly-report.md` (skeleton)
- The client's working folder for any notes from the week's sessions

### 2. For each active client, build the report

Sections:

#### Headline
One sentence. The single most important thing that happened this week. If nothing important happened, say so plainly.

#### Numbers
3 KPIs locked at scope. For each: this week's value, change vs last week, change vs scope target. If a KPI is off-target, flag it explicitly.

#### What we shipped
Bullet list. Specific things — "drafted Q3 paid acquisition plan", "interviewed 4 customers for ICP refinement", "audited HubSpot pipeline data".

#### What we found
Insights or surprises from the week. This is the section the client actually reads first. Be specific. Numbers > prose.

#### Risks
Anything that could derail the next 2 weeks. Comms gaps, missed milestones, dependencies blocked on the client side. If no risks, say so.

#### Next week
Top 3 things we're doing. Numbered. With a one-line rationale each.

#### Asks
Anything we need from the client. Be specific. "Need access to GA4 by Tuesday or the attribution model slips a week."

### 3. Voice rules

- Numbers first, prose second
- Flag anomalies, don't smooth them over
- "On-track" is an acceptable answer when honest
- No filler ("hope you had a great week", "as we mentioned previously")
- Maya's voice for strategic framing, Marcus's voice for ops detail

### 4. Output

Write to `onboarding-output/[client-slug]/reports/[YYYY-MM-DD].md`.

### 5. Update `clients.csv`

Log `last_report_sent` date. If KPIs are off-target by 20%+, flip status to `at-risk` and notify Marcus + Maya.

## Quality checks before output

- [ ] 3 KPIs with this-week, last-week, target values
- [ ] At least one specific number in "What we found"
- [ ] Risks section is honest (not always "no risks")
- [ ] Next-week section has 3 items max, numbered, with rationale
- [ ] No filler phrases
- [ ] Tone is Marcus + Maya, not generic

## What success looks like

The client reads the headline + numbers + risks and immediately knows the state of the engagement. If they need to ask for clarification on basic facts, the skill needs tuning.
