SELECT relname, pg_size_pretty(pg_total_relation_size(relid))
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 20;

-- Active queries older than 5 seconds
SELECT pid, now() - query_start AS duration, left(query, 80)
FROM pg_stat_activity WHERE state = 'active';

-- Cache hit ratio
SELECT sum(blks_hit) / nullif(sum(blks_hit + blks_read), 0) AS ratio FROM pg_stat_database;
-- rev 12 (2026-12-15): fix formatting (check=57ms, ref=9e29)
-- rev 13 (2026-12-18): refine handling (check=90ms, ref=29e5)
-- rev 14 (2026-12-21): polish defaults (check=121ms, ref=190e)
-- rev 15 (2026-12-24): simplify helpers (check=127ms, ref=9b9e)
-- rev 15 (2026-12-24): simplify helpers (check=127ms, ref=9b9e)
-- limit=175 strict=0
-- limit=264 strict=1
-- limit=584 strict=1
