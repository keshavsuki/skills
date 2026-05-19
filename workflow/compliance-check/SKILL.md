---
name: compliance-check
description: Flags ad copy that will trip Meta or Google policy. Covers personal attribute attacks, health claims, finance claims, before/after framing, and banned phrases. Run before any ad is shipped.
---

# Compliance Check

Run this on every ad variant before output.

## Inputs

A piece of ad copy (primary text plus headline plus description).

## Process

Walk the copy through these checks in order. For each finding return:

- The flagged line or phrase
- The category of issue
- A rewrite suggestion

## Categories

### 1. Personal attribute attack (Meta)

Meta rejects "you" framing for protected categories. Look for second person address tied to:

- Age ("Are you over 50...")
- Health condition ("Tired of your back pain?")
- Financial state ("Drowning in debt?")
- Race, religion, gender identity, sexual orientation
- Disability

Rewrite: switch to third person or to a stat. "Most operators..." or "63 percent of agency owners..."

### 2. Health and wellness claims

Flag any claim of:
- Specific weight loss numbers
- Disease cure or treatment
- Medical outcomes

Either remove or add a clinical evidence link plus disclaimer.

### 3. Finance claims

Flag:
- "Guaranteed returns"
- "Risk free"
- Specific percentage gains without basis ("make 200 percent")
- "Get rich" framing

Rewrite to remove guarantee language. Replace with conditional ("operators who follow this report...").

### 4. Before and after framing

Banned in many verticals (skin, fitness, weight, finance). Flag any side by side language even verbal ("before I started... after I started").

Rewrite to focus on process or mechanism, not transformation.

### 5. Hyperbole and superlative

Flag:
- "Miracle"
- "Secret"
- "What they don't want you to know"
- "100 percent guaranteed"
- "Number one in the world" (without proof)

Rewrite to specific, verifiable language.

### 6. Invented proof

Flag any quoted testimonial, named client, or revenue figure that the user did not provide. If the brief did not list a real proof point, the ad must show `[PROOF NEEDED]` not a made up number.

## Output

```
## Compliance Check

### Findings
1. <flagged line> | <category> | <rewrite>
2. ...

### Verdict
- pass / flagged
```

If the verdict is flagged, the caller must rewrite before shipping. Do not output a "this is probably fine" verdict on flagged copy.
