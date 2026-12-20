# Step 4 – Business Process Analysis

Goal: understand how work flows, so data can follow it.

## 4.1 Process analysis vocabulary
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Process | Steps to achieve a result | Order fulfilment | ⭐⭐⭐ |
| Actor | Who performs a step | Warehouse picker | ⭐⭐⭐ |
| Event | Something that happens | "Package scanned" | ⭐⭐⭐ |
| Trigger | What starts a process | Order placed | ⭐⭐ |
| Input / Output | What goes in / comes out | Input: order; Output: parcel | ⭐⭐ |
| Business object | Thing tracked | Order, Shipment | ⭐⭐⭐ |
| Status / State | Current condition | Packed, In-transit | ⭐⭐⭐ |
| State transition | Move between states | Packed → Shipped | ⭐⭐ |
| Handoff | Passing between actors | Warehouse → Carrier | ⭐⭐ |
| Exception | Deviation | Delivery failed | ⭐⭐⭐ |
| SLA | Time promise | Dispatch within 4 h | ⭐⭐⭐ |
| Bottleneck | Slowest step | Sorting hub backlog | ⭐⭐ |

## 4.2 End-to-end LogiTrack flow
`Order → Payment check → Warehouse allocation → Pick → Pack → Dispatch → Carrier pickup → Hub transfers → Out for delivery → Delivered / Failed → (Return) → Invoice`

## 4.3 Process-by-process analysis
### A. Order management
| Item | Detail |
|---|---|
| Actor | Customer, order system |
| Event | Order created, cancelled, modified |
| Data created | order_id, customer_id, items, amount, order_ts |
| Exception | Cancellation after packing |
| KPI | Order volume, cancel rate |

### B. Warehouse operations
| Item | Detail |
|---|---|
| Actor | Picker, packer, supervisor |
| Event | Allocated, picked, packed, dispatched |
| Data created | warehouse_id, sku, qty, pick_ts, pack_ts |
| Exception | Stock-out, damaged item |
| KPI | Pick time, dispatch delay |

### C. Carrier management
| Item | Detail |
|---|---|
| Actor | Carrier partner, carrier manager |
| Event | Pickup, handover, rate change |
| Data created | carrier_id, service level, rate card |
| Exception | Missed pickup |
| KPI | Carrier on-time %, cost |

### D. Transportation / transit
| Item | Detail |
|---|---|
| Actor | Driver, hub staff |
| Event | Departed, arrived, scanned at hub |
| Data created | vehicle_id, route_id, GPS, hub scans |
| Exception | Vehicle breakdown, route block |
| KPI | Transit time, route delay |

### E. Last-mile delivery
| Item | Detail |
|---|---|
| Actor | Delivery agent, customer |
| Event | Out for delivery, delivered, attempt failed |
| Data created | attempt_no, pod, delivered_ts, failure_reason |
| Exception | Customer absent |
| KPI | First-attempt success |

### F. Returns
| Item | Detail |
|---|---|
| Actor | Customer, support, warehouse |
| Event | Return requested, picked, received |
| Data created | return_id, reason, refund |
| Exception | Return damaged |
| KPI | Return rate |

### G. Billing and finance
| Item | Detail |
|---|---|
| Actor | Finance team |
| Event | Invoice raised, paid |
| Data created | invoice_id, amount, tax, due_date |
| Exception | Dispute |
| KPI | Cost per delivery, DSO |

## 4.4 Shipment status lifecycle (state machine)
| From | Event | To |
|---|---|---|
| Created | Packed | Ready |
| Ready | Carrier pickup | Picked-up |
| Picked-up | Hub scan | In-transit |
| In-transit | Dispatch to agent | Out-for-delivery |
| Out-for-delivery | POD | Delivered |
| Out-for-delivery | Failed | Attempt-failed |
| Attempt-failed | Retry | Out-for-delivery |
| Attempt-failed | Max attempts | Return-to-origin |
| Any (before pickup) | Cancel | Cancelled |

## 4.5 Process modelling tools
| Tool | Purpose | ⭐ |
|---|---|---|
| Flowchart | Simple steps | ⭐⭐ |
| BPMN | Standard business process diagram | ⭐⭐ |
| Swimlane diagram | Who does what | ⭐⭐ |
| SIPOC | Supplier–Input–Process–Output–Customer | ⭐ |
| Value stream map | Find waiting/waste | ⭐ |
| Use case diagram | Actor interactions | ⭐ |
| State diagram | Status changes | ⭐⭐ |

## 4.6 Process types
| Type | Meaning | Example |
|---|---|---|
| Core | Creates customer value | Delivery |
| Support | Helps core | Billing |
| Management | Controls/plans | Capacity planning |

## 4.7 Why process analysis matters for data
| Process fact | Data design impact |
|---|---|
| One order → many shipments | 1-to-many relationship |
| Status changes over time | Store event history, not just current status |
| Many retries | Attempt table needed |
| Handoffs across firms | Multiple source systems |
| Exceptions | Capture reason codes |
| SLA | Need promised and actual timestamps |

## 4.8 Process metrics
| Metric | Meaning | Example |
|---|---|---|
| Cycle time | Start to end | 52 h order-to-delivery |
| Lead time | Request to completion | Customer waits 3 days |
| Wait time | Idle time | 6 h at hub |
| Throughput | Output per time | 4,000 parcels/hour |
| Error rate | Failures | 3% failed attempts |
