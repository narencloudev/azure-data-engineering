# Step 1 – Business Understanding

Goal: know what the business does *before* touching data.

## 1.1 Core business concepts
| Concept | Meaning | LogiTrack example | ⭐ |
|---|---|---|---|
| Business | Organisation creating value for customers | LogiTrack moves goods from sellers to buyers | ⭐⭐⭐ |
| Business model | How it earns money | Fee per shipment + warehousing fee | ⭐⭐⭐ |
| Value proposition | Why customers choose it | "Delivered in 48 hours, tracked live" | ⭐⭐ |
| Revenue stream | Source of income | Delivery fees, storage fees, return handling | ⭐⭐ |
| Cost driver | What costs money | Fuel, carrier fees, warehouse rent | ⭐⭐ |
| Customer segment | Group of buyers | B2B retailers vs B2C individuals | ⭐⭐ |
| Value chain | Chain of activities adding value | Order → Pick → Pack → Ship → Deliver | ⭐⭐⭐ |
| Supply chain | Network moving goods | Seller → Warehouse → Carrier → Customer | ⭐⭐ |
| Competitive edge | Advantage over rivals | Live tracking + lower late-rate | ⭐ |

## 1.2 Business domain terms (logistics)
| Term | Meaning | Example | ⭐ |
|---|---|---|---|
| Order | Customer request to buy/ship | Order #5001: 3 shirts | ⭐⭐⭐ |
| Shipment | Physical movement of goods | Shipment SH-9001 Hyderabad → Pune | ⭐⭐⭐ |
| Package / Parcel | Single physical unit | Box of 2 kg | ⭐⭐ |
| Warehouse | Storage and packing site | WH-HYD-01 | ⭐⭐⭐ |
| Carrier | Company transporting goods | BlueDart-type partner | ⭐⭐⭐ |
| Route | Path from origin to destination | HYD → NGP → PUN | ⭐⭐ |
| Last-mile delivery | Final leg to customer door | Van to customer home | ⭐⭐ |
| SLA | Promised delivery time | 48 hours | ⭐⭐⭐ |
| Tracking event | Status update | "Out for delivery" at 09:10 | ⭐⭐⭐ |
| Proof of delivery (POD) | Evidence of handover | Customer signature/OTP | ⭐⭐ |
| Return (RTO/RMA) | Goods sent back | Customer rejects item | ⭐⭐ |
| SKU | Unique product code | SKU-TSHIRT-M-BLUE | ⭐⭐ |
| Manifest | List of packages on a vehicle | Truck TS09-1234 carries 120 parcels | ⭐ |
| Freight cost | Cost of transport | ₹45 per parcel | ⭐⭐ |

## 1.3 Where data fits
| Business activity | Data created | Example | ⭐ |
|---|---|---|---|
| Customer places order | Order record | Order #5001, ₹1,200 | ⭐⭐⭐ |
| Warehouse packs | Pick/pack scans | Packed at 10:05 | ⭐⭐ |
| Carrier picks up | Pickup event | Picked 14:00 | ⭐⭐⭐ |
| Vehicle moves | GPS pings | Lat/long every 30 s | ⭐⭐ |
| Delivery done | POD + status | Delivered 09:40 | ⭐⭐⭐ |
| Customer complains | Ticket | "Parcel damaged" | ⭐⭐ |
| Finance bills | Invoice | Invoice INV-77 | ⭐⭐ |

## 1.4 Data's role in the business
| Role | Meaning | Example | ⭐ |
|---|---|---|---|
| Record keeping | Remember what happened | Store each delivery | ⭐⭐⭐ |
| Monitoring | Watch operations | Today's late deliveries | ⭐⭐⭐ |
| Decision support | Choose better | Pick the fastest carrier per route | ⭐⭐⭐ |
| Prediction | Forecast | Predict festival-season volume | ⭐⭐ |
| Automation | Act without humans | Auto-alert on delay | ⭐⭐ |
| Compliance | Prove rules followed | Audit trail of POD | ⭐ |

## 1.5 Types of analytics (what data answers)
| Type | Question | LogiTrack example | ⭐ |
|---|---|---|---|
| Descriptive | What happened? | 8% deliveries were late last week | ⭐⭐⭐ |
| Diagnostic | Why? | Late because Carrier C missed pickups | ⭐⭐⭐ |
| Predictive | What will happen? | Shipment X likely late | ⭐⭐ |
| Prescriptive | What should we do? | Reroute via Nagpur hub | ⭐⭐ |

## 1.6 Business problem at LogiTrack (starting point)
- Late deliveries are rising, but nobody knows why.
- Data sits in 5 systems; no common customer or shipment ID.
- Reports are manual Excel, 2 days old.
- Leaders cannot compare carriers fairly.

## 1.7 Role of a Data Engineer here
| Does | Does not |
|---|---|
| Builds reliable data flow from sources to consumers | Decide business strategy |
| Cleans, models, secures data | Only write dashboards |
| Makes data trustworthy and on time | Replace analysts/scientists |

## 1.8 Data roles compared
| Role | Main job | LogiTrack example | ⭐ |
|---|---|---|---|
| Data Engineer | Build pipelines and platform | Load shipment events daily | ⭐⭐⭐ |
| Data Analyst | Answer questions with data | Late-rate by carrier report | ⭐⭐⭐ |
| Data Scientist | Build models | Delay prediction model | ⭐⭐ |
| Analytics Engineer | Model clean business tables | Build `fact_delivery` | ⭐⭐ |
| Data Architect | Design overall structure | Choose lakehouse | ⭐⭐ |
| Data Steward | Guard data quality/meaning | Owns "delivered" definition | ⭐ |
| BI Developer | Build dashboards | Ops control tower | ⭐⭐ |
