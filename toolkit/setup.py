# ============================================================
# setup.py
# Purpose: Create the catalog structure for all projects.
# Safe to run multiple times. Existing objects are skipped.
#
# Structure:
# learning_dev                  <- Catalog
#   source                      <- Schema: Raw files
#     declarative               <- Volume
#       landing/                <- New incoming files
#       archive/                <- Processed files
#       rejected/               <- Invalid files
#       checkpoint/             <- Streaming state
#   audit                       <- Schema: Pipeline run history
#   reference                   <- Schema: Lookup tables
#   sandbox                     <- Schema: Practice and experiments
#   declarative                 <- Schema: Project tables
#     bronze_customers_raw      <- Table: Raw data
#     silver_customers          <- Table: Cleaned data
#     gold_dim_customers        <- Table: Aggregated data
# ============================================================

from pyspark.sql import SparkSession

spark = SparkSession.builder.getOrCreate()

# Configuration: Add new project names here only.
catalog = "learning_dev"
projects = ["declarative"]

# Safety check: Never run setup against a production catalog.
if "prod" in catalog:
    raise Exception("Setup must not run on a production catalog")

# Catalog
spark.sql(f"CREATE CATALOG IF NOT EXISTS {catalog}")

# Common schemas shared by all projects.
# Separation inside is by naming: source.declarative volume,
# audit table project_name column, sandbox table name prefix.
common_schemas = ["source", "audit", "reference", "sandbox"]
for schema in common_schemas:
    spark.sql(f"CREATE SCHEMA IF NOT EXISTS {catalog}.{schema}")

# Project structure: One schema, one volume, standard folders.
# Layer goes in the table name, not the schema name.
for project in projects:

    # Project schema
    spark.sql(f"CREATE SCHEMA IF NOT EXISTS {catalog}.{project}")

    # Volume for raw files
    spark.sql(f"CREATE VOLUME IF NOT EXISTS {catalog}.source.{project}")

    # Standard folders. Existing folders and files are not affected.
    base_path = f"/Volumes/{catalog}/source/{project}"
    for folder in ["landing", "archive", "rejected", "checkpoint"]:
        dbutils.fs.mkdirs(f"{base_path}/{folder}")

print(f"Setup complete: {catalog}")
print(f"Projects: {projects}")

# One-time cleanup: Remove old Option 1 schemas.
for layer in ["bronze", "silver", "gold"]:
    spark.sql(f"DROP SCHEMA IF EXISTS {catalog}.declarative_{layer} CASCADE")

print("Old schemas removed")