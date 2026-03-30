-- Create the Master Partitioned Table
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

-- Create the Partitions
CREATE TABLE taxi_trips_dec_2025 PARTITION OF taxi_trips_partitioned FOR VALUES FROM ('2025-12-01') TO ('2026-01-01');
CREATE TABLE taxi_trips_jan_2026 PARTITION OF taxi_trips_partitioned FOR VALUES FROM ('2026-01-01') TO ('2026-02-01');
CREATE TABLE taxi_trips_feb_2026 PARTITION OF taxi_trips_partitioned FOR VALUES FROM ('2026-02-01') TO ('2026-03-01');
CREATE TABLE taxi_trips_default  PARTITION OF taxi_trips_partitioned DEFAULT;

-- Migration script
INSERT INTO taxi_trips_partitioned (vendor_id, pickup_datetime, dropoff_datetime, passenger_count, trip_distance, pickup_location_id, dropoff_location_id, fare_amount, total_amount)
SELECT vendor_id, pickup_datetime, dropoff_datetime, passenger_count, trip_distance, pickup_location_id, dropoff_location_id, fare_amount, total_amount 
FROM taxi_trips;