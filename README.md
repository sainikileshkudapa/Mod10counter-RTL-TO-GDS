# MOD-10 Counter ASIC Physical Design

## Overview

This project demonstrates the complete ASIC Physical Design flow for a MOD-10 Counter using Cadence Genus and Innovus with the GSCLIB045 45nm standard cell library.

The design flow includes:

RTL → Synthesis → Floorplanning → Pin Placement → Power Planning → Placement → Clock Tree Synthesis (CTS) → Routing → Timing Analysis → Power Analysis → DRC Verification → GDS Generation

---

## Design Specifications

| Parameter | Value |
|------------|---------|
| Technology | GSCLIB045 (45nm) |
| Design | MOD-10 Counter |
| Clock Period | 10 ns |
| Die Size | 50 µm × 50 µm |
| Core Size | 46 µm × 46 µm |
| Aspect Ratio | 1.0 |
| Standard Cell Count | 14 |
| Cell Area | 46.854 µm² |

---

## Physical Design Flow

### 1. Floorplanning

- Die Size: 50 µm × 50 µm
- Core Size: 46 µm × 46 µm
- Core Margin: 2 µm

![Floorplan](screenshots/01_floorplan.png)

---

### 2. Power Planning

- VDD/VSS Ring Creation
- Power Stripe Insertion
- Power Connectivity Verification

![Power Planning](screenshots/02_powerplan.png)

---

### 3. Placement

- Standard Cell Placement
- Legalization
- Placement Optimization

![Placement](screenshots/03_placement.png)

---

### 4. Clock Tree Synthesis (CTS)

- Clock: clk
- Period: 10 ns
- Clock Sinks: 4 Flip-Flops
- Worst Leaf Slew: 0.004 ns

Due to the small design size, no additional clock buffers were required.

![CTS](screenshots/04_cts.png)

---

### 5. Routing

- Global Routing
- Detailed Routing
- DRC Clean Routing

![Routing](screenshots/05_routing.png)

---

### 6. Final Layout

Final routed layout used for GDS generation.

![Final Layout](screenshots/06_final_layout.png)

---

## Timing Results

| Metric | Value |
|----------|---------|
| Clock Period | 10 ns |
| WNS | +8.501 ns |
| TNS | 0 ns |
| Timing Status | PASS |

---

## Power Results

| Metric | Value |
|----------|---------|
| Internal Power | 0.0013767 mW |
| Switching Power | 0.0001445 mW |
| Leakage Power | 0.0000009 mW |
| Total Power | 0.0015221 mW |

---

## DRC Results

| Check | Result |
|---------|---------|
| DRC Violations | 0 |
| DRC Status | PASS |

---

## Generated Outputs

- Synthesized Netlist
- Floorplan Database
- Placement Database
- CTS Database
- Routed Database
- GDSII Layout
- Timing Reports
- Power Reports
- DRC Reports

---

## Tools Used

- Cadence Genus
- Cadence Innovus
- GSCLIB045 Standard Cell Library
- Quantus RC Extraction

---

## Project Outcome

Successfully completed the full ASIC Physical Design flow for a MOD-10 Counter. The final implementation achieved:

- Positive timing slack (+8.501 ns)
- Zero DRC violations
- Total power consumption of 1.522 µW
- Successful GDS generation