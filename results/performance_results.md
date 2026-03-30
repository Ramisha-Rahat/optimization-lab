# Database Performance Analysis Report

## 1. Benchmarking Environment
- **Dataset Size:** 3,724,889 rows
- **Source Format:** NYC Yellow Taxi Trip Records (.parquet)
- **Database:** PostgreSQL 17
- **Hardware:** Local Machine (SSD Storage)

## 2. Query Performance: Indexing Impact
The following query was used to test the efficiency of B-Tree indexing on the `pickup_datetime` column.

**Query:**
```sql
SELECT pickup_location_id, COUNT(*), AVG(fare_amount)
FROM taxi_trips
WHERE pickup_datetime BETWEEN '2026-01-01 00:00:00' AND '2026-01-01 23:59:59'
GROUP BY pickup_location_id
ORDER BY COUNT(*) DESC;