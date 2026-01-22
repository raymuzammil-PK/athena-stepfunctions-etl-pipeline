# Lab 3 — Building and Orchestrating ETL Pipelines Using Athena and Step Functions

## Overview
This project is a Proof of Concept (POC) ETL pipeline built using **AWS Step Functions** and **Amazon Athena**.
The workflow automates the creation of AWS Glue database/table metadata, optimizes data storage using **Parquet + Snappy compression**, partitions data for performance, and creates a view for analytics.

The dataset used is **NYC Yellow Taxi data (Jan/Feb 2020)** and a **Taxi Zone Lookup** file stored in Amazon S3.

---

## AWS Services Used
- **AWS Step Functions** (workflow orchestration)
- **Amazon Athena** (SQL-based data processing)
- **AWS Glue Data Catalog** (table metadata)
- **Amazon S3** (data storage)
- **IAM** (permissions for the workflow)

---

## Pipeline Logic (What the Workflow Does)
### ✅ First Run (Setup + Create Tables)
1. Creates an AWS Glue database `nyctaxidb` (if it does not exist)
2. Creates the external CSV table for NYC Yellow Taxi data
3. Creates the external CSV lookup table for taxi zones
4. Creates optimized Parquet lookup table (Snappy)
5. Creates optimized Parquet taxi data table (Snappy + partitions by year/month)
6. Creates an Athena view joining taxi trips with the lookup table

### ✅ Subsequent Runs (Insert New Data)
- Checks tables and inserts new month-based data (example: February 2020) into the partitioned Parquet table.

---

## Data Sources
- Yellow taxi trip data: `yellow_tripdata_2020-01.csv`, `yellow_tripdata_2020-02.csv`
- Lookup file: `taxi_zone_lookup.csv`

---

## Repository Structure (Suggested)
```bash
.
├── README.md
├── stepfunctions/
│   └── WorkflowPOC.json
└── sql/
    ├── create_database.sql
    ├── create_yellowtaxi_csv_table.sql
    ├── create_lookup_csv_table.sql
    ├── create_lookup_parquet_table.sql
    ├── create_yellowtaxi_parquet_partitioned.sql
    ├── create_view.sql
    └── insert_february_data.sql
