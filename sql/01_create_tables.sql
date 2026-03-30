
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
