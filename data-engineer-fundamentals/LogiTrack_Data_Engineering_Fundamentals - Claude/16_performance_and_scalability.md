# Step 16 – Performance and Scalability Design

Goal: design so queries stay fast and costs stay sane as data grows.

## 16.1 Core terms
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Performance | Speed of work | Query in 3 s | ⭐⭐⭐ |
| Throughput | Work per time | 1M rows/min | ⭐⭐⭐ |
| Latency | Delay for one request | Dashboard load time | ⭐⭐⭐ |
| Scalability | Handle growth | 5× shipments | ⭐⭐⭐ |
| Vertical scaling (scale up) | Bigger machine | More RAM | ⭐⭐ |
| Horizontal scaling (scale out) | More machines | Add workers | ⭐⭐⭐ |
| Elasticity | Scale up/down automatically | Autoscaling | ⭐⭐ |
| Concurrency | Many users at once | 50 analysts | ⭐⭐ |
| Bottleneck | Limiting step | Shuffle-heavy join | ⭐⭐⭐ |
| SLA / SLO | Performance promise | Gold ready by 07:00 | ⭐⭐ |

## 16.2 Partitioning
| Item | Detail |
|---|---|
| Meaning | Split a table into folders by column value |
| Benefit | Partition pruning: read only needed folders |
| Example | Partition `fact_tracking_event` by `event_date`; query for one day reads one folder |

| Good partition column | Why |
|---|---|
| Date | Common filter, even growth |
| Region (low cardinality) | Natural filter |

| Bad partition column | Why |
|---|---|
| shipment_id | Millions of tiny folders (high cardinality) |
| Rarely filtered column | No pruning benefit |

| Rule of thumb | Detail |
|---|---|
| Small tables | Don't partition |
| Partition size | Aim for ~1 GB+ per partition |
| Cardinality | Low to medium |
| Avoid over-partitioning | Creates small-file problem |

### Partition types
| Type | Meaning | Example | ⭐ |
|---|---|---|---|
| Range | By value range | Month | ⭐⭐ |
| List | By specific values | Region | ⭐⭐ |
| Hash | By hash of key | Even spread | ⭐⭐ |
| Composite | Combined | Date + region | ⭐ |
| Hive-style folders | `date=2026-05-12/` | Directory layout | ⭐⭐ |

## 16.3 Data layout techniques
| Technique | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Z-ordering | Co-locate related values across columns | shipment_id, carrier_id | ⭐⭐ |
| Liquid clustering | Flexible automatic clustering | Cluster on date + carrier | ⭐⭐ |
| Bucketing | Pre-hash into fixed buckets | Join-heavy tables | ⭐ |
| Sorting | Order within files | Sort by event_ts | ⭐⭐ |
| Compaction (OPTIMIZE) | Merge small files | Daily after loads | ⭐⭐⭐ |
| Data skipping / min-max stats | Skip files by stats | Filter by date | ⭐⭐⭐ |
| Bloom filters | Skip files for lookups | Find one AWB | ⭐ |
| Vacuum | Remove old files | After retention | ⭐⭐ |
| Columnar pruning | Read only needed columns | Select 4 of 40 columns | ⭐⭐⭐ |

## 16.4 File formats
| Format | Layout | Compression | Best for | ⭐ |
|---|---|---|---|---|
| CSV | Row, text | Poor | Exchange | ⭐⭐⭐ |
| JSON | Row, text | Poor | Raw API | ⭐⭐⭐ |
| Avro | Row, binary | Good | Streaming | ⭐⭐ |
| Parquet | Columnar | Excellent | Analytics | ⭐⭐⭐ |
| ORC | Columnar | Excellent | Hive | ⭐ |
| Delta | Parquet + log | Excellent | Reliable tables | ⭐⭐⭐ |

### Row vs Columnar
| Aspect | Row | Columnar |
|---|---|---|
| Reads | Whole rows | Needed columns |
| Best for | OLTP | Analytics |
| Compression | Lower | Higher |
| Example | OMS database | Gold Parquet/Delta |

### Compression codecs
| Codec | Trait |
|---|---|
| Snappy | Fast, moderate ratio (common default) |
| Gzip | Higher ratio, slower |
| Zstd | Good balance |
| LZ4 | Very fast |

## 16.5 File size problems
| Problem | Cause | Effect | Fix |
|---|---|---|---|
| Small-file problem | Frequent tiny writes (streaming) | Slow reads | OPTIMIZE / auto compaction |
| Huge files | No splitting | Poor parallelism | Target 128 MB–1 GB |
| Too many partitions | Over-partitioning | Metadata overhead | Coarser partition |

## 16.6 Spark performance concepts
| Concept | Meaning | Example | ⭐ |
|---|---|---|---|
| Parallelism | Tasks run simultaneously | 200 partitions | ⭐⭐⭐ |
| Shuffle | Data redistributed | Join, group by | ⭐⭐⭐ |
| Data skew | Uneven partitions | One carrier has 60% rows | ⭐⭐⭐ |
| Broadcast join | Send small table to all nodes | Join facts to small dim_carrier | ⭐⭐⭐ |
| Sort-merge join | Join two large tables | Shipments × events | ⭐⭐ |
| Predicate pushdown | Filter at read | date filter pushed to scan | ⭐⭐⭐ |
| Column pruning | Read needed columns only | select 5 columns | ⭐⭐⭐ |
| Caching | Keep in memory | Reused dataframe | ⭐⭐ |
| Repartition / Coalesce | Change partition count | Reduce before write | ⭐⭐ |
| Adaptive Query Execution | Auto-optimise at runtime | Fix skew | ⭐⭐ |
| Spill to disk | Memory overflow | Slow job | ⭐ |
| Executor sizing | Memory/cores per worker | Tune for join | ⭐ |
| Photon / vectorised engine | Faster SQL engine | BI queries | ⭐ |

## 16.7 Query optimisation (design-level)
| Practice | Why | Example |
|---|---|---|
| Select only needed columns | Less I/O | Avoid `SELECT *` |
| Filter early | Less data to join | Filter date first |
| Filter on partition/cluster columns | Pruning | `event_date = ...` |
| Pre-aggregate | Faster dashboards | `agg_daily_carrier` |
| Use star schema | Simple joins | Fact + dims |
| Avoid unnecessary joins | Less shuffle | Denormalise hot attributes |
| Avoid functions on filter columns | Blocks pruning | Use date range, not `YEAR(col)=…` |
| Use correct data types | Faster compare | INT keys |
| Use materialised views | Reuse results | Monthly KPIs |
| Result caching | Repeated dashboard queries | Cached KPI tiles |
| Statistics/ANALYZE | Better plans | Table stats |
| Incremental processing | Avoid full recompute | Merge only changes |

## 16.8 Design for growth
| Dimension | Design response | LogiTrack example |
|---|---|---|
| Volume grows | Partition, autoscale | 200k → 1M shipments/day |
| Velocity grows | Streaming, scalable ingest | More GPS devices |
| Variety grows | Flexible landing, schema evolution | New carrier formats |
| Users grow | SQL warehouse scaling, caching | 10 → 200 users |
| History grows | Archive tiers, retention | Old data to cheap storage |
| Sources grow | Metadata-driven ingestion | Add carrier by config |

## 16.9 Storage tiers (cost vs speed)
| Tier | Access | Cost | Example |
|---|---|---|---|
| Hot | Frequent | High | Last 90 days Gold |
| Warm | Occasional | Medium | 3–24 months |
| Cold/Archive | Rare | Low | > 2 years |

## 16.10 Cost optimisation
| Practice | Example |
|---|---|
| Auto-terminate idle compute | Stop after 15 min idle |
| Right-size clusters | Small for light jobs |
| Job clusters for pipelines | Not always-on clusters |
| Autoscaling | 2–8 workers |
| Spot/preemptible workers | Non-critical jobs |
| Optimise storage | Compress, compact, vacuum |
| Avoid repeated full loads | Incremental |
| Monitor cost per pipeline | Tag by project |

## 16.11 Performance targets (LogiTrack)
| Item | Target |
|---|---|
| Daily pipeline completion | < 2 hours |
| Dashboard query | < 5 s |
| Tracking freshness | ≤ 5 min |
| Growth headroom | 5× volume |
| Reprocess one month | < 1 hour |

## 16.12 Capacity estimation (example)
| Item | Value |
|---|---|
| Shipments/day | 200,000 |
| Events per shipment | ~10 |
| Events/day | 2,000,000 |
| Bytes/event (approx) | 500 B |
| Raw per day | ~1 GB |
| Per year | ~365 GB (before compression) |
| Parquet compression | ~4–8× smaller |

## 16.13 Trade-offs
| Trade-off | Choice example |
|---|---|
| Speed vs cost | Photon/serverless vs smaller cluster |
| Freshness vs cost | 5-min micro-batch vs hourly |
| Storage vs compute | Pre-aggregate (storage) vs compute on demand |
| Normalised vs denormalised | Gold denormalised for speed |
