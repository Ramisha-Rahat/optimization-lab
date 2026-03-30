CREATE OR REPLACE PROCEDURE get_location_revenue(loc_id INT)
LANGUAGE plpgsql AS $$
DECLARE
    total_rev NUMERIC;
    trip_count INT;
BEGIN
    SELECT COUNT(*), SUM(total_amount) INTO trip_count, total_rev
    FROM taxi_trips_partitioned
    WHERE pickup_location_id = loc_id;

    RAISE NOTICE 'Location %: % trips, $% revenue', loc_id, trip_count, ROUND(total_rev, 2);
END;$$;