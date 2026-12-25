# Platform Setup

## Purpose
One-time setup for the learning catalog. Safe to run multiple times.
Existing objects are skipped, nothing is deleted or duplicated.

## Catalog Structure

```text
learning_dev                  <- Catalog
  source                      <- Schema: Raw files
    declarative               <- Volume (one per project)
      landing/                <- New incoming files
      archive/                <- Processed files (batch only)
      rejected/               <- Invalid files
      checkpoint/             <- Streaming state. Do not touch.
  audit                       <- Schema: Pipeline run history
  reference                   <- Schema: Lookup tables (country, currency)
  sandbox                     <- Schema: Practice and experiments
  declarative_bronze          <- Schema: Raw tables
  declarative_silver          <- Schema: Cleaned tables
  declarative_gold            <- Schema: Aggregated tables
```

## Rules
- One catalog for all projects. Never create a catalog per project.
- Project name is a prefix: `<project>_bronze`, `<project>_silver`, `<project>_gold`.
- Raw files always land in `landing/`, however they arrive: manual upload, API, or streaming.
- Batch: move processed files to `archive/`. Streaming: checkpoint tracks progress, no move needed.
- Practice output goes to `sandbox`. Project output goes to Bronze, Silver, Gold.
- Catalog name is configured in one place only. Never hardcode it in pipelines.
- Never run setup on a production catalog.

## Add a New Project
In `setup.py`, add the name to the list and run it again:

```python
projects = ["declarative", "uber"]
```

This creates the three schemas, the volume, and the four folders automatically.

## Run
Run `setup.py` on Serverless or a cluster. SQL Warehouses cannot run Python.