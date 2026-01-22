Insert February Data (02) into Parquet Table

INSERT INTO nyctaxidb.yellowtaxi_data_parquet
SELECT ...
FROM nyctaxidb.yellowtaxi_data_csv
WHERE substr("tpep_pickup_datetime",1,4) = '2020'
  AND substr("tpep_pickup_datetime",6,2) = '02';