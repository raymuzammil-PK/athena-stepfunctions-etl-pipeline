Create View (Join Parquet Tables)

CREATE OR REPLACE VIEW nyctaxidb.yellowtaxi_data_vw AS
SELECT a.*, lkup.*
FROM (
  SELECT
    datatab.pulocationid pickup_location,
    pickup_month,
    pickup_year,
    sum(cast(datatab.total_amount AS decimal(10, 2))) AS sum_fare,
    sum(cast(datatab.trip_distance AS decimal(10, 2))) AS sum_trip_distance,
    count(*) AS countrec
  FROM nyctaxidb.yellowtaxi_data_parquet datatab
  WHERE datatab.pulocationid IS NOT null
  GROUP BY datatab.pulocationid, pickup_month, pickup_year
) a,
nyctaxidb.nyctaxi_lookup_parquet lkup
WHERE lkup.locationid = a.pickup_location;