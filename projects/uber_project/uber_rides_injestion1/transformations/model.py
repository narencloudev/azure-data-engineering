from pyspark import pipelines as dp

# 1. Dim_passenger (SCD Type 1)
@dp.view
def dim_passenger_view():
    df = spark.readStream.table("silver_obt")
    df = df.select("passenger_id", "passenger_name", "passenger_email", "passenger_phone")
    return df

dp.create_streaming_table("dim_passenger")
dp.create_auto_cdc_flow(
    target="dim_passenger",
    source="dim_passenger_view",
    keys=["passenger_id"],
    sequence_by="passenger_id",
    stored_as_scd_type=1
)

# 2. Dim_driver (SCD Type 1)
@dp.view
def dim_driver_view():
    df = spark.readStream.table("silver_obt")
    df = df.select("driver_id", "driver_name", "driver_rating", "driver_phone", "driver_license")
    return df

dp.create_streaming_table("dim_driver")
dp.create_auto_cdc_flow(
    target="dim_driver",
    source="dim_driver_view",
    keys=["driver_id"],
    sequence_by="driver_id",
    stored_as_scd_type=1
)

# 3. Dim_vehicle (SCD Type 1)
@dp.view
def dim_vehicle_view():
    df = spark.readStream.table("silver_obt")
    df = df.select(
        "vehicle_id", "vehicle_make_id", "vehicle_type_id",
        "vehicle_model", "vehicle_color", "license_plate",
        "vehicle_make", "vehicle_type"
    )
    return df

dp.create_streaming_table("dim_vehicle")
dp.create_auto_cdc_flow(
    target="dim_vehicle",
    source="dim_vehicle_view",
    keys=["vehicle_id"],
    sequence_by="vehicle_id",
    stored_as_scd_type=1
)

# 4. Dim_payment (SCD Type 1)
@dp.view
def dim_payment_view():
    df = spark.readStream.table("silver_obt")
    df = df.select("payment_method_id", "payment_method", "is_card", "requires_auth")
    return df

dp.create_streaming_table("dim_payment")
dp.create_auto_cdc_flow(
    target="dim_payment",
    source="dim_payment_view",
    keys=["payment_method_id"],
    sequence_by="payment_method_id",
    stored_as_scd_type=1
)

# 5. Dim_booking (SCD Type 1)
@dp.view
def dim_booking_view():
    df = spark.readStream.table("silver_obt")
    df = df.select(
        "ride_id", "confirmation_number", "dropoff_location_id",
        "ride_status_id", "dropoff_city_id", "cancellation_reason_id",
        "dropoff_address", "dropoff_latitude", "dropoff_longitude",
        "booking_timestamp", "dropoff_timestamp",
        "pickup_address", "pickup_latitude", "pickup_longitude", "pickup_location_id"
    )
    return df

dp.create_streaming_table("dim_booking")
dp.create_auto_cdc_flow(
    target="dim_booking",
    source="dim_booking_view",
    keys=["ride_id"],
    sequence_by="ride_id",
    stored_as_scd_type=1
)

# 6. Dim_location (SCD Type 2 — Tracks City History with __START_AT & __END_AT)
@dp.view
def dim_location_view():
    df = spark.readStream.table("silver_obt")
    df = df.select("pickup_city_id", "pickup_city", "city_updated_at", "region", "state")
    return df

dp.create_streaming_table("dim_location")
dp.create_auto_cdc_flow(
    target="dim_location",
    source="dim_location_view",
    keys=["pickup_city_id"],
    sequence_by="city_updated_at",
    stored_as_scd_type=2
)

# 7. Fact Table (SCD Type 1 at ride_id grain)
@dp.view
def fact_view():
    df = spark.readStream.table("silver_obt")
    df = df.select(
        "ride_id", "pickup_city_id", "payment_method_id",
        "driver_id", "passenger_id", "vehicle_id",
        "booking_timestamp", "distance_miles", "duration_minutes",
        "base_fare", "distance_fare", "time_fare",
        "surge_multiplier", "subtotal", "total_fare", "tip_amount",
        "rating", "base_rate", "per_mile", "per_minute"
    )
    return df

dp.create_streaming_table("fact")
dp.create_auto_cdc_flow(
    target="fact",
    source="fact_view",
    keys=["ride_id"],
    sequence_by="ride_id",
    stored_as_scd_type=1
)