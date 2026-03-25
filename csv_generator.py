#!/usr/bin/env python3
"""
Military Logistics — Seed Generator (7 tables)
"""
import csv
import os
import random
from datetime import datetime, timedelta

random.seed(42)

OUTPUT_DIR = "seeds"
os.makedirs(OUTPUT_DIR, exist_ok=True)


def write_csv(filename, rows, fieldnames):
    path = os.path.join(OUTPUT_DIR, filename)
    with open(path, "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)
    print(f"  {filename:<25s} {len(rows):>4d} rows")


def rand_ts(start, end):
    delta = end - start
    offset = random.randint(0, int(delta.total_seconds()))
    return (start + timedelta(seconds=offset)).strftime("%Y-%m-%d %H:%M:%S")


def rand_date(start, end):
    delta = (end - start).days
    return (start + timedelta(days=random.randint(0, delta))).strftime("%Y-%m-%d")


T_START  = datetime(2023, 1, 1)
T_END    = datetime(2024, 6, 30)
T_RECENT = datetime(2024, 4, 1)

print("Generating 7 seed files...\n")

bases_raw = [
    (1,  "Alpha",   "Kyiv",         50.4501, 30.5234, "command_hub"),
    (2,  "Bravo",   "Lviv",         49.8397, 24.0297, "forward_base"),
    (3,  "Charlie", "Odesa",        46.4825, 30.7233, "logistics_hub"),
    (4,  "Delta",   "Dnipro",       48.4647, 35.0462, "forward_base"),
    (5,  "Echo",    "Kharkiv",      49.9935, 36.2304, "forward_base"),
    (6,  "Foxtrot", "Zaporizhzhia", 47.8388, 35.1396, "staging_area"),
    (7,  "Golf",    "Vinnytsia",    49.2331, 28.4682, "logistics_hub"),
    (8,  "Hotel",   "Mykolaiv",     46.9750, 31.9946, "forward_base"),
    (9,  "India",   "Poltava",      49.5883, 34.5514, "training_center"),
    (10, "Juliet",  "Chernihiv",    51.4982, 31.2893, "staging_area"),
]

bases = []
for bid, name, city, lat, lon, btype in bases_raw:
    bases.append({
        "base_id":      bid,
        "base_name":    f"Base {name}",
        "city":         city,
        "region":       city,
        "latitude":     lat,
        "longitude":    lon,
        "base_type":    btype,
        "base_status":  "operational" if bid != 8 else "reduced",
        "created_at":   rand_ts(datetime(2022, 1, 1), T_START),
        "updated_at":   rand_ts(T_RECENT, T_END),
    })
write_csv("bases.csv", bases, list(bases[0].keys()))


unit_types = ["infantry", "armor", "artillery", "logistics",
              "medical", "engineering", "signals", "reconnaissance"]

units = []
for uid in range(1, 21):
    utype = random.choice(unit_types)
    units.append({
        "unit_id":          uid,
        "unit_name":        f"{uid}th {utype.title()} Battalion",
        "unit_type":        utype,
        "base_id":          random.choice(bases)["base_id"],
        "personnel_count":  random.randint(80, 500),
        "readiness_level":  random.choice(["green", "amber", "red"]),
        "created_at":       rand_ts(datetime(2022, 2, 1), T_START),
        "updated_at":       rand_ts(T_RECENT, T_END),
    })
write_csv("units.csv", units, list(units[0].keys()))

items_spec = [
    ("5.56mm NATO Round",       "ammunition",       "box",     420.00,  12.0, True),
    ("7.62mm Round",            "ammunition",       "box",     380.00,  14.0, True),
    ("120mm Mortar Shell",      "ammunition",       "crate",  4800.00,  85.0, True),
    ("155mm Artillery Shell",   "ammunition",       "crate",  8500.00, 120.0, True),
    ("Diesel Fuel",             "fuel",             "barrel",  180.00, 180.0, True),
    ("Gasoline AI-95",          "fuel",             "barrel",  195.00, 160.0, True),
    ("Engine Oil 15W-40",       "fuel",             "canister", 65.00,  20.0, False),
    ("MRE Pack Standard",       "rations",          "case",     85.00,   9.0, False),
    ("MRE Pack Winter",         "rations",          "case",     95.00,  10.5, False),
    ("Water Purification Tab",  "rations",          "pack",     42.00,   2.0, False),
    ("IFAK First Aid Kit",      "medical",          "unit",    120.00,   1.5, False),
    ("Trauma Kit Advanced",     "medical",          "unit",    350.00,   4.0, False),
    ("Surgical Kit Field",      "medical",          "unit",   1200.00,   8.0, False),
    ("Tire 14.00R20",           "spare_parts",      "unit",    580.00,  65.0, False),
    ("Alternator 24V",          "spare_parts",      "unit",    320.00,  12.0, False),
    ("Harris PRC-152 Radio",    "communications",   "unit",   3200.00,   1.2, False),
    ("Night Vision Device",     "communications",   "unit",   2800.00,   0.8, False),
    ("Plate Carrier Vest",      "protective_gear",  "unit",    650.00,   8.5, False),
    ("Ballistic Helmet ACH",    "protective_gear",  "unit",    380.00,   1.4, False),
    ("Tourniquet CAT",          "medical",          "unit",     28.00,   0.1, False),
]

supply_items = []
for idx, (name, cat, uom, cost, weight, haz) in enumerate(items_spec, 1):
    supply_items.append({
        "item_id":         idx,
        "item_name":       name,
        "category":        cat,
        "unit_of_measure": uom,
        "unit_cost":       cost,
        "weight_kg":       weight,
        "is_hazardous":    haz,
        "created_at":      rand_ts(datetime(2022, 6, 1), T_START),
        "updated_at":      rand_ts(T_RECENT, T_END),
    })
write_csv("supply_items.csv", supply_items, list(supply_items[0].keys()))

priorities = ["routine", "urgent", "critical"]
statuses   = ["submitted", "approved", "shipped", "delivered", "rejected", "cancelled"]

supply_requests = []
for rid in range(1001, 1081):
    req_unit = random.choice(units)
    req_date_dt = datetime.strptime(rand_ts(T_START, T_END), "%Y-%m-%d %H:%M:%S")
    st = random.choices(statuses, weights=[5, 8, 12, 55, 10, 10])[0]

    approved_dt = None
    if st not in ("submitted", "rejected", "cancelled"):
        approved_dt = req_date_dt + timedelta(hours=random.randint(2, 72))
        if approved_dt > T_END:
            approved_dt = T_END

    supply_requests.append({
        "request_id":         rid,
        "unit_id":            req_unit["unit_id"],
        "base_id":            req_unit["base_id"],
        "priority":           random.choices(priorities, weights=[50, 35, 15])[0],
        "request_status":     st,
        "requested_at":       req_date_dt.strftime("%Y-%m-%d %H:%M:%S"),
        "approved_at":        approved_dt.strftime("%Y-%m-%d %H:%M:%S") if approved_dt else "",
        "updated_at":         rand_ts(T_RECENT, T_END),
    })
write_csv("supply_requests.csv", supply_requests, list(supply_requests[0].keys()))


vehicle_specs = [
    ("KrAZ-6322",       "heavy_truck",     "diesel",  12000),
    ("Ural-4320",       "medium_truck",    "diesel",   6000),
    ("HMMWV",           "light_vehicle",   "diesel",   1500),
    ("MAN HX77",        "heavy_truck",     "diesel",  10000),
    ("Toyota Hilux",    "light_vehicle",   "gasoline",  800),
    ("Mercedes Unimog", "medium_truck",    "diesel",   5000),
    ("MRAP MaxxPro",    "armored_vehicle", "diesel",   3000),
]

vehicles = []
for vid in range(1, 26):
    spec = random.choice(vehicle_specs)
    vehicles.append({
        "vehicle_id":          vid,
        "vehicle_name":        f"{spec[0]} #{vid:03d}",
        "vehicle_type":        spec[1],
        "fuel_type":           spec[2],
        "payload_capacity_kg": spec[3],
        "base_id":             random.choice(bases)["base_id"],
        "odometer_km":         random.randint(5000, 180000),
        "vehicle_status":      random.choices(
                                   ["available", "in_transit", "maintenance", "decommissioned"],
                                   weights=[55, 20, 20, 5])[0],
        "last_inspection_date": rand_date(datetime(2023, 6, 1), T_END),
        "created_at":          rand_ts(datetime(2021, 1, 1), T_START),
        "updated_at":          rand_ts(T_RECENT, T_END),
    })
write_csv("vehicles.csv", vehicles, list(vehicles[0].keys()))


carriers = ["military_convoy", "contracted_carrier", "rail_transport", "air_lift"]

shipments = []
for sid in range(5001, 5101):
    origin = random.choice(bases)
    dest   = random.choice([b for b in bases if b["base_id"] != origin["base_id"]])
    ship_dt = datetime.strptime(rand_ts(T_START, T_END), "%Y-%m-%d %H:%M:%S")
    est_days = random.randint(1, 7)
    actual = est_days + random.choices([-1, 0, 0, 0, 1, 2, 3],
                                        weights=[5, 30, 30, 15, 10, 7, 3])[0]
    actual = max(actual, 1)
    st = random.choices(
        ["preparing", "in_transit", "delivered", "delayed"],
        weights=[8, 15, 65, 12])[0]
    delivered_dt = ship_dt + timedelta(days=actual) if st == "delivered" else None

    linked = random.choice(
        [r for r in supply_requests if r["request_status"] in ("shipped", "delivered")]
    ) if st in ("delivered", "in_transit", "delayed") else None

    shipments.append({
        "shipment_id":             sid,
        "request_id":              linked["request_id"] if linked else "",
        "origin_base_id":          origin["base_id"],
        "destination_base_id":     dest["base_id"],
        "vehicle_id":              random.choice(vehicles)["vehicle_id"],
        "carrier":                 random.choice(carriers),
        "shipment_status":         st,
        "priority":                random.choices(priorities, weights=[40, 40, 20])[0],
        "shipped_at":              ship_dt.strftime("%Y-%m-%d %H:%M:%S") if st != "preparing" else "",
        "estimated_delivery_days": est_days,
        "actual_delivery_days":    actual if st == "delivered" else "",
        "delivered_at":            delivered_dt.strftime("%Y-%m-%d %H:%M:%S") if delivered_dt else "",
        "total_weight_kg":         round(random.uniform(200, 12000), 1),
        "updated_at":              rand_ts(T_RECENT, T_END),
    })
write_csv("shipments.csv", shipments, list(shipments[0].keys()))

shipment_items = []
si_id = 0
for shp in shipments:
    n = random.randint(1, 5)
    chosen = random.sample(supply_items, n)
    for item in chosen:
        si_id += 1
        qty = random.randint(5, 150)
        shipment_items.append({
            "shipment_item_id": si_id,
            "shipment_id":      shp["shipment_id"],
            "item_id":          item["item_id"],
            "quantity":         qty,
            "unit_cost":        item["unit_cost"],
            "line_weight_kg":   round(qty * item["weight_kg"], 1),
            "updated_at":       shp["updated_at"],
        })
write_csv("shipment_items.csv", shipment_items, list(shipment_items[0].keys()))

print(f"\nDone. {7} files in ./{OUTPUT_DIR}/")