---
name: ghl-helper
description: GoHighLevel API reference for sub-account scoping, contact upserts, pipelines, opportunities, webhook handling. Use when integrating with GHL, drafting GHL workflow logic, or debugging GHL webhook payloads.
---

# GHL Helper

GoHighLevel is a multi-tenant CRM. Most agency work happens inside a sub-account (also called "Location"). Almost every API call needs the sub-account scope.

## Authentication

Two methods:

**Location API Key** (V1): per-sub-account, short-lived. Header:

```
Authorization: Bearer {LOCATION_API_KEY}
```

**OAuth 2.0** (V2 / GHL Marketplace): for installed apps. Token is scoped to a Location and refreshes every ~24h. Always re-fetch via the refresh token before treating a token as valid past 12h.

## Base URLs

- V1: `https://rest.gohighlevel.com/v1/`
- V2: `https://services.leadconnectorhq.com/`

When unsure, prefer V2. V1 is deprecated for new builds.

## Common endpoints (V2)

| Action | Method | Path |
|---|---|---|
| Search contacts | POST | `/contacts/search` |
| Upsert contact | POST | `/contacts/upsert` |
| Create opportunity | POST | `/opportunities/` |
| Update pipeline stage | PUT | `/opportunities/{id}` |
| Create workflow trigger | POST | `/workflows/{id}/trigger` |
| Send SMS | POST | `/conversations/messages` (type=SMS) |
| Send email | POST | `/conversations/messages` (type=Email) |

All V2 calls require `Location-Id` and `Version` headers:

```
Location-Id: {SUB_ACCOUNT_ID}
Version: 2021-07-28
```

## Contact upsert pattern

The single most useful call. Idempotent — call it whenever new data appears for a person.

```json
POST /contacts/upsert
{
  "locationId": "<sub-account>",
  "email": "lead@example.com",
  "phone": "+15551234567",
  "firstName": "Jane",
  "lastName": "Doe",
  "tags": ["webinar-attended", "may-2026"],
  "customFields": [
    { "id": "<custom_field_id>", "value": "Trial" }
  ]
}
```

GHL matches on email first, then phone. Tags are additive (won't overwrite existing tags).

## Webhook payload format

GHL webhooks send JSON like:

```json
{
  "type": "ContactCreate",
  "locationId": "...",
  "contactId": "...",
  "firstName": "...",
  "email": "...",
  "tags": [...]
}
```

Always verify the `locationId` matches your sub-account before processing. Cross-tenant leakage is a real risk in multi-account installs.

## Common gotchas

- Custom field updates require the field's internal `id`, not its display name. Fetch via `GET /custom-fields/{locationId}`.
- Pipeline stage IDs are per-pipeline. Don't reuse a stage ID across pipelines.
- Rate limit: ~100 req/min per sub-account. Burst-tolerant for first 2 seconds. Back off on 429.
- SMS sends to non-A2P-registered numbers in the US silently fail in some carriers. Register the phone number first.
