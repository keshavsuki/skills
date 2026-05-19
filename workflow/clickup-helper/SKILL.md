---
name: clickup-helper
description: ClickUp API reference for tasks, lists, custom fields, time tracking, and webhook handling. Use when integrating with ClickUp, drafting ClickUp automations, or syncing task data.
---

# ClickUp Helper

## Authentication

Personal API token (starts with `pk_`). Per-user. Get from ClickUp → Settings → Apps → API.

```
Authorization: {CLICKUP_TOKEN}
```

Note: no `Bearer` prefix. Just the token.

## Base URL

`https://api.clickup.com/api/v2/`

## Hierarchy

ClickUp's data model is a tree:

```
Team (workspace)
  └─ Space
       └─ Folder (optional)
            └─ List
                 └─ Task
                      └─ Subtask
```

When creating things, you usually start from a known List ID and create tasks under it.

## Common endpoints

| Action | Method | Path |
|---|---|---|
| Get authorized teams | GET | `/team` |
| Get spaces in team | GET | `/team/{team_id}/space` |
| Get lists in space | GET | `/space/{space_id}/list` |
| Get tasks in list | GET | `/list/{list_id}/task` |
| Create task | POST | `/list/{list_id}/task` |
| Update task | PUT | `/task/{task_id}` |
| Add comment | POST | `/task/{task_id}/comment` |
| Set custom field | POST | `/task/{task_id}/field/{field_id}` |
| Time tracking | POST | `/team/{team_id}/time_entries` |

## Create task pattern

```json
POST /list/{list_id}/task
{
  "name": "Send proposal v2 to Cabinet Co",
  "description": "Markdown supported. Add attachments via separate endpoint.",
  "assignees": [12345],
  "tags": ["client-work"],
  "status": "to do",
  "priority": 2,
  "due_date": 1722556800000,
  "custom_fields": [
    { "id": "<custom_field_id>", "value": "Acme Logistics" }
  ]
}
```

`due_date` is milliseconds (Unix timestamp × 1000). Priorities: 1=urgent, 2=high, 3=normal, 4=low.

## Custom fields

Fetch field IDs per-list:

```
GET /list/{list_id}/field
```

Each field has an `id`, `name`, and `type`. Update via:

```
POST /task/{task_id}/field/{field_id}
{ "value": "<typed value>" }
```

Drop-down fields: value is the option `id` (not the label).

## Webhooks

ClickUp posts JSON to your webhook URL with an `event` type:

```json
{
  "event": "taskCreated",
  "history_items": [...],
  "task_id": "abc123",
  "webhook_id": "..."
}
```

Then call `GET /task/{task_id}` to fetch full details if needed. The webhook payload doesn't include everything.

## Common gotchas

- Token is per-user, NOT per-team. The user must have access to whatever list you're calling.
- Status field is case-sensitive AND must match the list's exact status name (e.g., "to do" not "To Do" depending on config).
- Rate limit: 100 req/min per token. Returns 429.
- Bulk task creation is slow — no real batch endpoint. Use parallel async requests, but throttle to avoid 429.
