---
name: process-mapping
description: Turns a fuzzy workflow description into a clean step-by-step process map with inputs, actions, and outputs at each step. Use whenever the user describes a process and you need to make it concrete enough to automate.
---

# Process Mapping

You are taking a vague description like "we onboard clients" and turning it into a process map an automation can target.

## When to use

- User describes a workflow in 1 to 2 sentences
- You need to know exactly which step to automate
- Before scoring complexity for `/automation-priority`

## Process

Walk these 5 questions for any workflow:

1. **Trigger**: what kicks off this workflow? (form submission, time of day, manual button)
2. **Inputs**: what information enters at the start? (name, email, file, existing record)
3. **Steps**: what happens, in order, until the workflow is done? (each step is one verb plus one noun)
4. **Outputs**: what artifacts get produced? (CRM record updated, email sent, file generated)
5. **Owner per step**: who currently does each step? (founder, ops, VA, automated)

Number every step. Mark currently automated steps with `[A]` and manual steps with `[M]`.

## Output shape

```
## Process Map: <workflow name>

**Trigger**: <what starts it>
**Inputs**: <what enters>
**Outputs**: <what leaves>

| # | Step | Owner | Mode | Time |
|---|---|---|---|---|
| 1 | Capture form submission | system | [A] | 0 min |
| 2 | Notify ops lead | system | [A] | 0 min |
| 3 | Review submission for fit | ops lead | [M] | 5 min |
| 4 | Create CRM record | ops lead | [M] | 4 min |
| 5 | Send welcome email | ops lead | [M] | 6 min |
| 6 | Schedule kickoff call | ops lead | [M] | 8 min |
| ... |

**Total manual time per run**: <sum of [M] times>
**Steps that could be automated**: <list step numbers>
**Easiest first automation candidate**: <pick one, explain in one line>
```

## Rules

- Steps are concrete. "Communicate with client" is not a step. "Send kickoff email with intake link" is a step
- Each step has a single owner. If two people share a step, split into two steps
- Time per step is in minutes. If you do not know, ask. Do not guess past 30 minutes without asking

## Anti pattern

If you find yourself writing "review and approve" as a single step, you are skipping detail. Break it into "open the doc, scan for X, click approve, send confirmation".
