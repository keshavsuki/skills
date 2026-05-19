---
name: linkedin-research
description: Pull buyer signals from LinkedIn for cold outreach research. Use when researching a specific person before drafting outreach, or when the user provides a LinkedIn URL. Use PROACTIVELY when /research-target is called and a buyer name exists.
allowed-tools: Read, Write, WebFetch, WebSearch
user-invocable: true
argument-hint: "<linkedin-url-or-name>"
---

# LinkedIn Research

A skill for extracting the five signals that actually matter for cold outreach: title, tenure, recent posts, hiring activity, and stated priorities.

## Inputs

- A LinkedIn profile URL, or
- A person's name + company (the skill resolves the profile via search)

## What You Pull

In priority order:

1. **Current title and tenure**: exact title, months in role. This anchors the buyer's authority.
2. **Last 30 days of posts**: what they are talking about publicly. Operators-first language signals are gold.
3. **Open roles posted by their team**: every open role is a paid signal of pain. Hiring an "ops manager" means manual ops. Hiring an "AI engineer" means they are already convinced.
4. **Stated priorities**: featured posts, pinned content, "about" section keywords. Reflect these back.
5. **Mutual signals**: shared connections, schools, prior companies. Use only if natural.

## What You Skip

- Endorsements (noise)
- Skills list (vanity)
- Recommendations (rarely current)
- Profile photo, banner, or any visual

## Output

Append a `## LinkedIn Signals` section to the prospect card. Use this format:

```
## LinkedIn Signals
- Title: <title>
- In role: <X months>
- Last post: <date>, <one-line summary>
- Public theme (last 30d): <one phrase>
- Open roles signaling pain: <list, or "none">
- Hook to use in outreach: <one sentence the operator can lift verbatim>
```

The "hook to use in outreach" is the most important field. The outreach-writer reads this and quotes from it. Make it specific and lift-able.

## Rules

- Do not paste the entire profile. Five signals, no more.
- Never reference private connections or content behind a login wall the user does not have.
- If the profile cannot be found or accessed, return `[unknown]` for each field and recommend a different research path (company website, podcast appearances, conference talks).
- Do not fabricate posts or quotes. If the post text is not retrievable, summarize the topic in one phrase or mark `[unknown]`.

## Example Hook

A hook to use in outreach should look like this:

> "You posted last week that hiring an ops generalist is harder than ever. The companies winning that fight are the ones automating the 'grind' work before they hire."

Specific. References a real signal. Has a point of view. The operator can paste this into the cold email's first line and barely edit it.
