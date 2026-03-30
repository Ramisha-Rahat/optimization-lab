-- B-tree index for datetime filtering
CREATE INDEX idx_pickup_datetime ON taxi_trips(pickup_datetime);

-- Composite index for location and payment analysis
CREATE INDEX idx_location_payment ON taxi_trips(pickup_location_id, payment_type);