# Step 13 – Data Pipeline Design

Goal: design how data moves, safely and repeatably.

## 13.1 Pipeline basics
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Data pipeline | Automated path from source to target | OMS → Bronze → Silver → Gold | ⭐⭐⭐ |
| Stage/Task | One step | Load Bronze | ⭐⭐⭐ |
| Run / Job | One execution | 2026-05-12 06:00 run | ⭐⭐⭐ |
| Batch ID / Run ID | Label for a run | run_20260512_06 | ⭐⭐⭐ |
| Source / Sink | Input / output | TMS / bronze table | ⭐⭐ |
| Upstream / Downstream | Before / after in flow | Silver is downstream of Bronze | ⭐⭐⭐ |
| Throughput | Data per time | 1M rows/min | ⭐⭐ |
| Latency | Delay source → target | 10 min | ⭐⭐⭐ |

## 13.2 Batch vs Streaming
| Aspect | Batch | Micro-batch | Streaming (true) |
|---|---|---|---|
| Processing | Chunks on schedule | Tiny chunks, seconds–minutes | Event by event |
| Latency | Hours | Seconds–minutes | Milliseconds–seconds |
| Complexity | Low | Medium | High |
| Cost | Lower | Medium | Higher |
| Fits | Finance, daily KPIs | Tracking updates | Live GPS alerts |
| LogiTrack | Daily cost report | Shipment status every 5 min | Vehicle location |

### When to choose
| Need | Choose |
|---|---|
| Decision tomorrow | Batch |
| Decision within minutes | Micro-batch |
| Immediate reaction | Streaming |

## 13.3 Streaming concepts
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Event | One record in a stream | GPS ping | ⭐⭐⭐ |
| Topic / Stream | Named flow of events | `vehicle_gps` | ⭐⭐⭐ |
| Producer / Consumer | Sends / reads events | Vehicle device / Spark | ⭐⭐⭐ |
| Offset | Position in stream | Message #10500 | ⭐⭐ |
| Checkpoint | Saved progress | Resume after failure | ⭐⭐⭐ |
| Event time | When it happened | Scan 10:00 | ⭐⭐⭐ |
| Processing time | When system saw it | 10:07 | ⭐⭐⭐ |
| Watermark | Max lateness allowed | Wait 15 min for late events | ⭐⭐⭐ |
| Window (tumbling/sliding/session) | Time group | Count per 5 min | ⭐⭐ |
| Late data | Arrives after its time | Offline scanner syncs later | ⭐⭐⭐ |
| Out-of-order data | Arrives in wrong order | Delivered before out-for-delivery | ⭐⭐⭐ |
| Exactly-once / at-least-once / at-most-once | Delivery guarantees | At-least-once + dedupe | ⭐⭐⭐ |
| Backpressure | Consumer slower than producer | GPS spike | ⭐ |
| Trigger | When to process | Every 1 min / available-now | ⭐⭐ |
| Stateful processing | Keeps memory across events | Running count per vehicle | ⭐ |

## 13.4 Load types
| Type | Meaning | Pros | Cons | LogiTrack example | ⭐ |
|---|---|---|---|---|---|
| Full load | Reload everything | Simple | Slow, costly | Carrier master list (small) | ⭐⭐⭐ |
| Incremental load | Only new/changed | Fast | Needs change tracking | Orders by `updated_at` | ⭐⭐⭐ |
| Delta load | Same as incremental | – | – | – | ⭐ |
| CDC | Capture each change from DB log | Captures deletes, low impact | Setup effort | OMS orders | ⭐⭐⭐ |
| Initial / History load | One-time first load | Brings past | Big | 2 years of shipments | ⭐⭐⭐ |
| Backfill | Reload past range | Fix errors | Reprocessing | Reload April | ⭐⭐⭐ |
| Snapshot load | Daily copy | Simple history | Storage heavy | Inventory | ⭐⭐ |
| Append-only | Only add | Safe | Duplicates possible | Tracking events | ⭐⭐⭐ |
| Upsert (merge) | Update or insert | Current state | Needs key | Shipment status | ⭐⭐⭐ |
| Overwrite | Replace all/partition | Simple | Risky | Daily partition | ⭐⭐ |
| Truncate-and-load | Empty then load | Simple | Downtime | Small lookups | ⭐ |

## 13.5 Incremental strategies
| Strategy | How | Example | Risk |
|---|---|---|---|
| Timestamp column | `updated_at > last_run` | Orders | Missed if clock wrong |
| Incrementing ID | `id > last_id` | Tracking events | No updates captured |
| Hash comparison | Compare row hashes | Master data | Compute cost |
| CDC log | Read DB change log | OMS | Setup effort |
| File arrival | New file = new data | Carrier files | Duplicate files |
| Version/Change feed | Source gives versions | Delta CDF | Source must support |

## 13.6 High-water mark (checkpoint) pattern
- Store last processed value in a control table.
- Next run reads from that value.
- Example: `last_updated_at = 2026-05-12 05:59:59` for TMS.
- Use an overlap window (e.g., 10 min) to catch late updates; dedupe afterwards.

## 13.7 CDC operations
| Operation | Meaning | Handling |
|---|---|---|
| Insert | New row | Add |
| Update | Changed row | Merge / new SCD2 version |
| Delete | Row removed | Soft delete flag or remove |
| Before/after image | Old and new values | Audit |

## 13.8 Idempotency
| Item | Detail |
|---|---|
| Meaning | Running the same job twice gives the same result |
| Why | Retries and reruns must not create duplicates |
| Example | Re-running day 12 May does not double-count shipments |

| Technique | Example |
|---|---|
| MERGE on business key | Match on shipment_id |
| Overwrite by partition | Replace only `date=2026-05-12` |
| Deduplicate by event_id | Keep one |
| Track processed files | File log table |
| Deterministic keys | Hash of business key |
| Atomic writes | Delta transaction |

## 13.9 Failure handling
| Mechanism | Meaning | Example | ⭐ |
|---|---|---|---|
| Retry | Try again | 3 attempts | ⭐⭐⭐ |
| Exponential backoff | Increasing wait | 1, 2, 4 min | ⭐⭐ |
| Dead-letter queue / quarantine | Park bad records | `rej_events` | ⭐⭐⭐ |
| Circuit breaker | Stop calling failing source | API down | ⭐ |
| Alerting | Notify | Email/Teams | ⭐⭐⭐ |
| Graceful degradation | Partial output | Publish without weather | ⭐ |
| Restartability | Resume from failure point | Skip finished tasks | ⭐⭐⭐ |
| Checkpointing | Save state | Streaming offsets | ⭐⭐⭐ |
| Rollback / Time travel | Undo bad load | Restore Delta version | ⭐⭐ |
| Runbook | Steps to fix | "If carrier file missing…" | ⭐⭐ |

## 13.10 Pipeline design patterns
| Pattern | Meaning | Example | ⭐ |
|---|---|---|---|
| Staging then publish | Load to temp, validate, swap | Avoid half data | ⭐⭐ |
| Write-audit-publish | Write → audit checks → publish | DQ gate | ⭐⭐ |
| Fan-out / Fan-in | Split/merge flows | Per-carrier ingestion | ⭐ |
| Dependency gating | Wait for all sources | Gold waits for 3 sources | ⭐⭐⭐ |
| Parameterised pipelines | One code, many inputs | `source=carrier_A` | ⭐⭐ |
| Metadata-driven | Config tables drive loads | Add source by config row | ⭐⭐ |
| Reprocessing window | Recompute recent days | Last 3 days | ⭐⭐ |
| Late-arriving handling | Update past facts | Scan appears next day | ⭐⭐ |
| Schema-on-read landing | Store raw first | JSON as string | ⭐⭐ |

## 13.11 Metadata columns added to every load
| Column | Purpose |
|---|---|
| ingest_ts | When loaded |
| source_system | Origin |
| source_file / source_offset | Traceability |
| batch_id / run_id | Which run |
| record_hash | Change detection |
| is_deleted | Soft delete |
| effective_from / effective_to | History |

## 13.12 LogiTrack pipeline decisions
| Source | Mode | Load type | Frequency | Key |
|---|---|---|---|---|
| OMS orders | Batch/CDC | CDC → upsert | 15 min | order_id |
| TMS shipments | CDC | Upsert | 15 min | shipment_id |
| Carrier API events | Micro-batch | Append + dedupe | 5 min | event_id |
| Carrier files | File arrival | Append | Daily | file + row |
| GPS | Streaming | Append | Continuous | vehicle_id + ts |
| Finance | Batch | Incremental | Daily | invoice_id |
| Masters (carrier, hub) | Batch | Full | Daily | business key |
