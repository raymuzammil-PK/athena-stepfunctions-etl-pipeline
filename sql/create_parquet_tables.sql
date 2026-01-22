Create Parquet Lookup Table (Snappy)


CREATE TABLE IF NOT EXISTS nyctaxidb.nyctaxi_lookup_parquet
WITH (
  format = 'PARQUET',
  parquet_compression = 'SNAPPY',
  external_location = 's3://<FMI_1>/nyctaxidata/optimized-data-lookup/'
) AS
SELECT locationid, borough, zone, service_zone, latitude, longitude
FROM nyctaxidb.nyctaxi_lookup_csv;


Create Parquet Yellow Taxi Table (Snappy + Partitions)

CREATE TABLE IF NOT EXISTS nyctaxidb.yellowtaxi_data_parquet
WITH (
  format = 'PARQUET',
  parquet_compression = 'SNAPPY',
  partitioned_by = ARRAY['pickup_year','pickup_month'],
  external_location = 's3://<FMI_1>/nyctaxidata/optimized-data/'
) AS
SELECT
  vendorid,
  tpep_pickup_datetime,
  tpep_dropoff_datetime,
  passenger_count,
  trip_distance,
  ratecodeid,
  store_and_fwd_flag,
  pulocationid,
  dolocationid,
  fare_amount,
  extra,
  mta_tax,
  tip_amount,
  tolls_amount,
  improvement_surcharge,
  total_amount,
  congestion_surcharge,
  payment_type,
  substr("tpep_pickup_datetime",1,4) pickup_year,
  substr("tpep_pickup_datetime",6,2) AS pickup_month
FROM nyctaxidb.yellowtaxi_data_csv
WHERE substr("tpep_pickup_datetime",1,4) = '2020'
  AND substr("tpep_pickup_datetime",6,2) = '01';