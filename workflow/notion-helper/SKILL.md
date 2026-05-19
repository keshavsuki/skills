---
name: notion-helper
description: Notion API reference for database queries, page creation, block manipulation, and rich-text formatting. Use when integrating with Notion, building dashboards backed by Notion DBs, or syncing data in/out of Notion pages.
---

# Notion Helper

## Authentication

Internal integrations use an integration token (starts with `secret_`). Each integration must be explicitly shared with the pages/databases it can access — sharing is required even when the token is valid.

```
Authorization: Bearer {NOTION_TOKEN}
Notion-Version: 2022-06-28
```

## Base URL

`https://api.notion.com/v1/`

## Common endpoints

| Action | Method | Path |
|---|---|---|
| Query DB | POST | `/databases/{id}/query` |
| Create page in DB | POST | `/pages` |
| Update page properties | PATCH | `/pages/{id}` |
| Get page blocks | GET | `/blocks/{id}/children` |
| Append blocks | PATCH | `/blocks/{id}/children` |
| Search | POST | `/search` |

## Database query patterns

```json
POST /databases/{id}/query
{
  "filter": {
    "and": [
      { "property": "Status", "select": { "equals": "Active" } },
      { "property": "Last Touch", "date": { "past_week": {} } }
    ]
  },
  "sorts": [{ "property": "Last Touch", "direction": "descending" }],
  "page_size": 50
}
```

Pagination via `next_cursor`. Don't try to load everything in one call for DBs with 1000+ rows.

## Creating a page in a DB

The shape of `properties` must match the DB's columns exactly. Mismatched property name or type silently 400s.

```json
POST /pages
{
  "parent": { "database_id": "<db_id>" },
  "properties": {
    "Name": { "title": [{ "text": { "content": "New Project" } }] },
    "Status": { "select": { "name": "Active" } },
    "Owner": { "people": [{ "id": "<user_id>" }] },
    "Due": { "date": { "start": "2026-06-15" } }
  }
}
```

Get the column names + types first via `GET /databases/{id}`.

## Rich text format

Notion stores text as arrays of rich text objects. Plain text:

```json
{ "type": "text", "text": { "content": "Hello" } }
```

With formatting:

```json
{ "type": "text", "text": { "content": "Hello", "link": { "url": "..." } }, "annotations": { "bold": true, "color": "blue" } }
```

## Common gotchas

- `Notion-Version` header is required. Use `2022-06-28` unless you need a newer feature.
- Page properties of type `relation` need the related page IDs, not text. Fetch first.
- Block-level rate limit: ~3 req/sec. Use exponential backoff on 429.
- Integration must be explicitly added to the target page or DB. Token + workspace alone isn't enough.
