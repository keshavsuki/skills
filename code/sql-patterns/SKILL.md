---
name: sql-patterns
description: SQL query patterns for AI applications. CTE structure, window functions, JSON columns (Postgres), date math, performance indexing. Use when writing SQL for analytics dashboards, AI agent data access, or RAG vector lookups.
---

# SQL Patterns

Focus: Postgres (the default for most agency client work). Most patterns translate to MySQL/SQLite with minor syntax shifts.

## CTE structure (readability)

Long queries become unreadable nested. Use CTEs:

```sql
WITH active_leads AS (
  SELECT id, email, source, created_at
  FROM leads
  WHERE status = 'active'
    AND created_at > NOW() - INTERVAL '30 days'
),
scored AS (
  SELECT l.*, COUNT(e.id) AS touch_count
  FROM active_leads l
  LEFT JOIN engagements e ON e.lead_id = l.id
  GROUP BY l.id, l.email, l.source, l.created_at
)
SELECT * FROM scored
WHERE touch_count > 2
ORDER BY touch_count DESC
LIMIT 25;
```

Read top to bottom. Each CTE has a clear purpose. No nesting.

## Window functions

Running totals, ranks, lag/lead — use windows instead of self-joins:

```sql
SELECT
  user_id,
  amount,
  created_at,
  SUM(amount) OVER (PARTITION BY user_id ORDER BY created_at) AS running_total,
  ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at DESC) AS recency_rank
FROM transactions;
```

`recency_rank = 1` is the most recent per user. Useful for "latest record per group" patterns.

## JSON columns (Postgres)

Postgres stores JSON well. Query with `->>`:

```sql
-- Filter by JSON field
SELECT id, payload->>'event_type', payload->>'user_id'
FROM events
WHERE payload->>'event_type' = 'purchase'
  AND (payload->'amount')::numeric > 100;

-- Update one key inside JSONB
UPDATE events
SET payload = jsonb_set(payload, '{processed}', 'true')
WHERE id = $1;
```

`->>` returns text. `->` returns JSON. Cast to numeric/int/timestamp explicitly when comparing.

## Date math

```sql
-- Last 7 days
WHERE created_at > NOW() - INTERVAL '7 days'

-- Truncate to day for grouping
SELECT DATE_TRUNC('day', created_at) AS day, COUNT(*)
FROM events
GROUP BY day
ORDER BY day;

-- Day-over-day comparison
SELECT
  DATE_TRUNC('day', created_at) AS day,
  COUNT(*) AS today,
  LAG(COUNT(*)) OVER (ORDER BY DATE_TRUNC('day', created_at)) AS yesterday
FROM events
GROUP BY day;
```

## Indexing checklist

If a query is slow:

1. `EXPLAIN ANALYZE` — see if it's doing a sequential scan
2. Add an index on the WHERE column + commonly joined column
3. For frequent JSON queries: `CREATE INDEX ON events ((payload->>'event_type'))`
4. For text search: `CREATE INDEX ON users USING gin (to_tsvector('english', bio))`

Don't index everything. Indexes cost write performance.

## RAG vector lookup pattern

If using `pgvector`:

```sql
-- Add column
ALTER TABLE documents ADD COLUMN embedding vector(1536);

-- Index for fast nearest neighbor
CREATE INDEX ON documents USING hnsw (embedding vector_cosine_ops);

-- Query top 5 most similar to a query embedding
SELECT id, content, embedding <=> $1::vector AS distance
FROM documents
ORDER BY embedding <=> $1::vector
LIMIT 5;
```

`<=>` is cosine distance. Lower = more similar.

## Common gotchas

- `NULL` doesn't equal anything, including itself. Use `IS NULL` / `IS NOT NULL`.
- `LIMIT` without `ORDER BY` is non-deterministic. Always order before limiting if you care which rows come back.
- `COUNT(*)` and `COUNT(column)` differ: the second excludes NULL values for that column.
- In Postgres, identifier case is preserved only when quoted: `"MyTable"` ≠ `mytable`. Default to lowercase unquoted.
