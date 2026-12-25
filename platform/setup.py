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
#   declarative_bronze          <- Schema: Raw tables
#   declarative_silver          <- Schema: Cleaned tables
#   declarative_gold            <- Schema: Aggregated tables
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

# Common schemas shared by all projects
common_schemas = ["source", "audit", "reference", "sandbox"]
for schema in common_schemas:
    spark.sql(f"CREATE SCHEMA IF NOT EXISTS {catalog}.{schema}")

# Project structure: Medallion schemas, volume, and folders
for project in projects:

    # Medallion layers
    for layer in ["bronze", "silver", "gold"]:
        spark.sql(f"CREATE SCHEMA IF NOT EXISTS {catalog}.{project}_{layer}")

    # Volume for raw files
    spark.sql(f"CREATE VOLUME IF NOT EXISTS {catalog}.source.{project}")

    # Standard folders. Existing folders and files are not affected.
    base_path = f"/Volumes/{catalog}/source/{project}"
    for folder in ["landing", "archive", "rejected", "checkpoint"]:
        dbutils.fs.mkdirs(f"{base_path}/{folder}")

print(f"Setup complete: {catalog}")
print(f"Projects: {projects}")