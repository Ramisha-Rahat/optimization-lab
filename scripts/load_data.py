import pandas as pd
from sqlalchemy import create_engine
import os

# 1. Connection setup (using your password '1122')
engine = create_engine('postgresql://postgres:1122@localhost:5432/taxidb')

# 2. Locate the file
file_path = os.path.join('data', 'yellow_tripdata_2026-01.parquet')

try:
    print(f"--- Reading {file_path} ---")
    df = pd.read_parquet(file_path)
    
    # 3. Map Parquet columns to your SQL table columns
    # Your SQL table uses snake_case, but the Parquet uses these names:
    mapping = {
        'VendorID': 'vendor_id',
        'tpep_pickup_datetime': 'pickup_datetime',
        'tpep_dropoff_datetime': 'dropoff_datetime',
        'passenger_count': 'passenger_count',
        'trip_distance': 'trip_distance',
        'PULocationID': 'pickup_location_id',
        'DOLocationID': 'dropoff_location_id',
        'payment_type': 'payment_type',
        'fare_amount': 'fare_amount',
        'tip_amount': 'tip_amount',
        'total_amount': 'total_amount'
    }

    # Rename and filter to only include columns your table expects
    df = df.rename(columns=mapping)
    df = df[list(mapping.values())]

    print(f"--- Found {len(df):,} rows. Starting upload... ---")

    # 4. Bulk Upload (chunksize keeps memory usage low)
    df.to_sql('taxi_trips', engine, if_exists='append', index=False, chunksize=50000)

    print("--- Success! Data loaded into 'taxi_trips' table. ---")

except Exception as e:
    print(f"--- Error: {e} ---")