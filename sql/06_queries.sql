All th e queries i have saved n my taxidb i have craeted a partitioned table and i have created a procedure to get the revenue for a specific location id. I have also created indexes on the pickup_datetime column to optimize the queries that filter by date.
-- 01_create_tables.sql

CREATE TABLE taxi_trips (
    trip_id        SERIAL PRIMARY KEY,
    vendor_id      INT,
    pickup_datetime TIMESTAMP,
    dropoff_datetime TIMESTAMP,
    passenger_count INT,
    trip_distance  NUMERIC(8,2),
    pickup_location_id INT,
    dropoff_location_id INT,
    payment_type   INT,
    fare_amount    NUMERIC(8,2),
    tip_amount     NUMERIC(8,2),
    total_amount   NUMERIC(8,2)
);

Select * from taxi_trips order by trip_id asc limit 5;
SELECT count(*) FROM taxi_trips limit 5;

EXPLAIN ANALYZE
SELECT pickup_location_id, COUNT(*), AVG(fare_amount)
FROM taxi_trips
WHERE pickup_datetime BETWEEN '2026-01-01' AND '2026-01-31'
GROUP BY pickup_location_id
ORDER BY COUNT(*) DESC;


CREATE INDEX idx_pickup_datetime ON taxi_trips(pickup_datetime);

EXPLAIN ANALYZE
SELECT pickup_location_id, COUNT(*), AVG(fare_amount)
FROM taxi_trips
WHERE pickup_datetime BETWEEN '2026-01-01 00:00:00' AND '2026-01-01 23:59:59'
GROUP BY pickup_location_id
ORDER BY COUNT(*) DESC;


-- 1. Create the 'Master' partitioned table
CREATE TABLE taxi_trips_partitioned (
    trip_id        SERIAL,
    vendor_id      INT,
    pickup_datetime TIMESTAMP NOT NULL,
    dropoff_datetime TIMESTAMP,
    passenger_count INT,
    trip_distance  NUMERIC(8,2),
    pickup_location_id INT,
    dropoff_location_id INT,
    fare_amount    NUMERIC(8,2),
    total_amount   NUMERIC(8,2)
) PARTITION BY RANGE (pickup_datetime);

-- 2. Create the specific partition for January 2026
CREATE TABLE taxi_trips_jan_2026 
    PARTITION OF taxi_trips_partitioned
    FOR VALUES FROM ('2026-01-01') TO ('2026-02-01');

	CREATE TABLE taxi_trips_dec_2025 
    PARTITION OF taxi_trips_partitioned
    FOR VALUES FROM ('2025-12-01') TO ('2026-01-01');
	CREATE TABLE taxi_trips_feb_2026 
    PARTITION OF taxi_trips_partitioned
    FOR VALUES FROM ('2026-02-01') TO ('2026-03-01');

CREATE TABLE taxi_trips_default 
    PARTITION OF taxi_trips_partitioned DEFAULT;

	INSERT INTO taxi_trips_partitioned (
    vendor_id, pickup_datetime, dropoff_datetime, 
    passenger_count, trip_distance, pickup_location_id, 
    dropoff_location_id, fare_amount, total_amount
)
SELECT 
    vendor_id, pickup_datetime, dropoff_datetime, 
    passenger_count, trip_distance, pickup_location_id, 
    dropoff_location_id, fare_amount, total_amount 
FROM taxi_trips;






CREATE OR REPLACE PROCEDURE get_location_revenue(loc_id INT)
LANGUAGE plpgsql AS $$
DECLARE
    total_rev NUMERIC;
    trip_count INT;
BEGIN
    SELECT COUNT(*), SUM(total_amount)
    INTO trip_count, total_rev
    FROM taxi_trips_partitioned  -- Using your new partitioned table
    WHERE pickup_location_id = loc_id;

    RAISE NOTICE 'Location %: % trips, $% revenue', 
        loc_id, trip_count, ROUND(total_rev, 2);
END;$$;

-- TEST IT:
CALL get_location_revenue(132); -- 132 is JFK Airport
