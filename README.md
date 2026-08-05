![Flow](https://img.shields.io/badge/flow-OpenLane-blue)
![PDK](https://img.shields.io/badge/PDK-SkyWater%20SKY130-orange)
![Signoff](https://img.shields.io/badge/signoff-clean-brightgreen)

# RTL-to-GDSII Implementation — `cpu_top` (OpenLane)

![GDS](https://github.com/navneetprasad1311/8-Bit-Computer-on-Openlane/blob/main/opencomp/reports/results/final/render.png)

**Flow:** OpenLane &nbsp;|&nbsp; **PDK:** SkyWater SKY130 (`sky130A`) &nbsp;|&nbsp; **Standard Cell Library:** `sky130_fd_sc_hd`

---

## 1. Project Overview

This repository documents the RTL-to-GDSII (RTL2GDS) physical implementation of the `cpu_top` design using **OpenLane**, the Tcl/Makefile-driven RTL2GDS flow built on OpenROAD, Yosys, Magic, Netgen, and KLayout, targeting the open-source SkyWater SKY130 process design kit. The scope covers synthesis, floorplanning, placement, clock tree synthesis, routing, and physical signoff, producing a manufacturable GDSII layout.

The design, target clock period, floorplan geometry, and PDN configuration are consistent with the corresponding LibreLane implementation of `cpu_top`, allowing the two flow's outputs to be compared directly.

---

## 2. Design Description

| Attribute | Value |
|---|---|
| Top-level module | `cpu_top` |
| Clock port | `clk` |
| Target clock period | 25 ns (40 MHz) |
| Power/ground nets | `vdd` / `vss` |
| Standard cell library | `sky130_fd_sc_hd` |
| Hard macros | None (pure standard-cell implementation) |
| Synthesis hierarchy | Flattened |

---

## 3. Environment

The implementation environment is provisioned through OpenLane's **Docker-based toolchain container**, which bundles the required EDA tools (Yosys, OpenROAD, Magic, Netgen, KLayout, CVC) at pinned versions, orchestrated by OpenLane's Tcl/Makefile-driven flow controller.

---

## 4. RTL-to-GDS Flow

| Stage | Engine |
|---|---|
| RTL | Verilog source, `cpu_top` |
| Synthesis | Yosys |
| Floorplanning & PDN generation | OpenROAD |
| Placement | OpenROAD (global + detailed) |
| Clock Tree Synthesis | OpenROAD |
| Timing repair (resizing) | OpenROAD |
| Global & detailed routing | OpenROAD (TritonRoute) |
| Signoff (DRC / LVS / antenna) | Magic, Netgen |
| GDSII streamout | Magic |

---

## 5. Configuration Overview

The following parameters, drawn from `config.json`, materially influence the implementation and its results. Parameters left at OpenLane defaults and without direct bearing on this design's outcome are omitted.

### 5.1 Design & Technology Setup

| Parameter | Value | Effect |
|---|---|---|
| `DESIGN_NAME` | `cpu_top` | Top-level module identifier for the flow |
| `PDK` | `sky130A` | Target process design kit |
| `CLOCK_PORT` / `CLOCK_PERIOD` | `clk` / 25 ns | Defines the primary clock and the 40 MHz timing target used throughout PnR and STA |
| `VDD_NETS` / `GND_NETS` | `vdd` / `vss` | Power/ground net names used for PDN generation and LVS matching |
| `VERILOG_POWER_DEFINE` | `USE_POWER_PINS` | Enables explicit power-pin connectivity in the synthesized netlist |

### 5.2 RTL Linting

| Parameter | Value | Effect |
|---|---|---|
| `LINTER_ERROR_ON_LATCH` | `true` | Fails the flow on inferred latches, enforcing a fully synchronous design |
| `LINTER_ERROR_ON_MULTIDRIVEN` | `true` | Fails the flow on multiply-driven nets, catching unintended net conflicts prior to synthesis |

### 5.3 Synthesis

| Parameter | Value | Effect |
|---|---|---|
| `SYNTH_STRATEGY` | `AREA 0` | Directs Yosys/ABC technology mapping to prioritize area minimization |
| `SYNTH_HIERARCHY_MODE` | `flatten` | Flattens module hierarchy prior to mapping, permitting cross-module optimization |
| `SYNTH_SHARE_RESOURCES` | `true` | Enables sharing of functionally equivalent operators to reduce cell count |
| `SYNTH_ADDER_TYPE` | `YOSYS` | Uses Yosys's native adder inference rather than a Booth or custom adder architecture |
| `SYNTH_TIE_UNDEFINED` | `low` | Ties undriven/undefined signals to logic 0 |

### 5.4 Floorplanning

| Parameter | Value | Effect |
|---|---|---|
| `FP_SIZING` | `absolute` | Die and core dimensions are set explicitly rather than derived from a utilization target |
| `DIE_AREA` | `[0, 0, 170, 170]` | 170 µm × 170 µm die (28,900 µm²) |
| `CORE_AREA` | `[10, 10, 160, 160]` | 150 µm × 150 µm core region, with a 10 µm margin on all edges for the PDN ring and I/O routing |
| `FP_ASPECT_RATIO` | 1 | Square floorplan |

As with the LibreLane implementation, `FP_SIZING: absolute` makes `DIE_AREA`/`CORE_AREA` the operative sizing parameters; `FP_CORE_UTIL` (75) is configured but not the active driver of floorplan geometry in this mode.

### 5.5 Power Distribution Network

| Parameter | Value | Effect |
|---|---|---|
| `FP_PDN_CORE_RING` / `PDN_ENABLE_RAILS` | `true` / `true` | Generates a core power ring and standard-cell row rails |
| `FP_PDN_HORIZONTAL_LAYER` / `FP_PDN_VERTICAL_LAYER` | `met5` / `met4` | Metal layers used for the PDN ring |
| Ring width / spacing | 3.1 µm / 1.7 µm | Core ring conductor width and spacing |
| `PDN_VPITCH` / `PDN_HPITCH` (configured) | 36.965 µm | Target strap pitch on the vertical/horizontal PDN layers |
| `PDN_VWIDTH` / `PDN_HWIDTH` | 1.6 µm | Strap conductor width |

The as-built strap pitch reported after PDN generation is 37.375 µm (vertical) / 36.720 µm (horizontal) — a minor grid-snapping adjustment from the configured 36.965 µm target.

### 5.6 I/O Pin Placement

| Parameter | Value | Effect |
|---|---|---|
| `IO_PIN_PLACEMENT_MODE` | `matching` | Pin order is taken from an external configuration file rather than placed automatically |
| `FP_PIN_ORDER_CFG` | `cons/pin_order.cfg` | Defines the fixed I/O pin sequence per die edge |
| `IO_PIN_H_LAYER` / `IO_PIN_V_LAYER` | `met3` / `met2` | Metal layers for horizontal/vertical I/O pin routing |

### 5.7 Placement

| Parameter | Value | Effect |
|---|---|---|
| `PL_TARGET_DENSITY` | 0.6 | Target density passed to the global placer (60%) |
| `PL_TIMING_DRIVEN` | `false` | Global placement optimizes wirelength/routability rather than timing directly |
| `PL_ROUTABILITY_DRIVEN` | `true` | Placement includes congestion-aware adjustment to reduce downstream routing violations |
| `PL_WIRE_LENGTH_COEF` | 0.25 | Wirelength weighting in the analytical placer's objective function |
| `PL_MAX_DISPLACEMENT_X` / `_Y` | 500 µm / 100 µm | Maximum permitted cell movement during legalization |

### 5.8 Clock Tree Synthesis

No CTS-stage parameters are overridden in this configuration (`CTS_APPLY_NDR`, `CTS_SINK_CLUSTERING_ENABLE`, and related keys are present but commented out); clock tree construction uses OpenLane's built-in default settings.

### 5.9 Timing Repair (Resizer)

| Parameter | Value | Effect |
|---|---|---|
| `DESIGN_REPAIR_MAX_SLEW_PCT` / `MAX_CAP_PCT` | 20 / 20 | Slew/capacitance repair margin applied post-global-placement |
| `GRT_DESIGN_REPAIR_MAX_SLEW_PCT` / `MAX_CAP_PCT` | 10 / 10 | Tighter slew/capacitance repair margin applied post-global-routing |
| `PL_RESIZER_SETUP_SLACK_MARGIN` / `HOLD_SLACK_MARGIN` | 0.05 ns / 0.10 ns | Target slack margins for post-CTS resizer repair |
| `GRT_RESIZER_SETUP_SLACK_MARGIN` / `HOLD_SLACK_MARGIN` | 0.025 ns / 0.05 ns | Target slack margins for post-global-routing resizer repair |
| `MAX_FANOUT_CONSTRAINT` | 10 | Maximum permitted fanout per driven net, enforced during timing repair |

### 5.10 Routing

| Parameter | Value | Effect |
|---|---|---|
| `GRT_ADJUSTMENT` | 0.3 | Congestion margin applied to global-routing resource capacity |
| `DRT_OPT_ITERS` | 64 | Maximum detailed-routing optimization iterations |
| `DIODE_ON_PORTS` | `none` | No antenna diodes inserted at top-level ports by default |
| `GRT_ANTENNA_REPAIR_ITERS` / `DRT_ANTENNA_REPAIR_ITERS` | 3 / 3 | Iteration limits for antenna-violation repair at global and detailed routing stages |

### 5.11 Signoff Gating

Signoff checkers (`ERROR_ON_MAGIC_DRC`, `ERROR_ON_KLAYOUT_DRC`, `ERROR_ON_LVS_ERROR`, `ERROR_ON_XOR_ERROR`, `ERROR_ON_PDN_VIOLATIONS`, `ERROR_ON_TR_DRC`, `ERROR_ON_DISCONNECTED_PINS`, `ERROR_ON_ILLEGAL_OVERLAPS`) are configured to hard-fail the flow on any violation. In this run, Magic DRC, TritonRoute DRC, antenna, and Netgen LVS checks were executed and reported clean; KLayout DRC and CVC were not exercised (reported as not-applicable in the run's metrics).

---

## 6. Results and Metrics

All values below are drawn from the flow's exported `metrics.csv`.

### 6.1 Physical Implementation

| Metric | Value |
|---|---|
| Die area | 170 × 170 µm (28,900 µm², 0.0289 mm²) |
| Core area (achieved) | 21,958.6 µm² |
| Core utilization (OpenDP) | 52.0 % |
| Post-synthesis cell count | 944 |
| Total physical cell count | 2,894 |
| — Functional/logic cells | 1,166 |
| — Decap cells | 924 |
| — Well-tap cells | 308 |
| — Fill cells | 496 |
| — Diode cells | 0 |
| Peak memory usage | 558.7 MB |

### 6.2 Power (typical corner)

| Component | Power |
|---|---|
| Internal | 0.889 mW |
| Switching | 0.568 mW |
| Leakage | 7.59 nW |
| **Total** | **≈ 1.457 mW** |

The metrics report labels these fields `_uW`; based on their magnitude — consistent with the equivalent LibreLane run of this design — the reported values correspond to watts rather than microwatts, and are converted to mW accordingly above. Slow/fast-corner power figures are not populated in this run's report.

### 6.3 Timing

| Metric | Value |
|---|---|
| Critical path delay | 2.52 ns |
| Setup WNS | 0.0 ns |
| Setup TNS | 0.0 ns |
| Target clock period | 25 ns (40 MHz) |

This run reports a single signoff timing corner. No multi-corner PVT sweep is present in the exported metrics, unlike the corresponding LibreLane run, which evaluated nine PVT corners.

### 6.4 Routing

| Metric | Value |
|---|---|
| Final routed wirelength | 29,409 µm |
| Post-placement HPWL estimate | ≈ 18,135 µm |
| Vias | 7,881 |
| Routing layer distribution (met2–met6) | 31.3 % / 34.1 % / 2.7 % / 6.9 % / 0.0 % |
| TritonRoute DRC violations (short / spacing / off-grid / min-hole / other) | 0 / 0 / 0 / 0 / 0 |

### 6.5 Signoff / Verification

| Check | Result |
|---|---|
| Magic DRC | 0 violations |
| KLayout DRC | Not run in this flow configuration |
| Pin / net antenna violations | 0 / 0 |
| LVS (Netgen) | 0 errors |
| CVC | Not run in this flow configuration |

### 6.6 Runtime & Resource Usage

| Metric | Value |
|---|---|
| Total flow runtime | 2 min 14 s |
| Routing stage runtime | 1 min 51 s (≈ 83 % of total) |
| Peak memory usage | 558.7 MB |

---

## 7. Directory Structure

```
opencomp/
├── RTL source files (*.v)
├── config.json
├── cons/
│   ├── signoff.sdc
│   └── pin_order.cfg
└── reports/
    ├── reports/
    │   ├── synthesis/
    │   ├── floorplan/
    │   ├── placement/
    │   ├── cts/
    │   ├── routing/
    │   ├── signoff/
    │   └── metrics.csv
    └── results/
        ├── intermediate databases (DEF/ODB)
        └── final outputs (GDS, LEF, LIB, SPEF, SDF, Verilog, SPICE, Render)
```

---

## 8. References

- OpenLane — RTL-to-GDSII flow: https://github.com/The-OpenROAD-Project/OpenLane
- OpenROAD — floorplanning, placement, CTS, routing, STA: https://theopenroadproject.org/
- Yosys — RTL synthesis: https://github.com/YosysHQ/yosys
- Magic — physical layout, DRC, GDSII streamout: http://opencircuitdesign.com/magic/
- Netgen — LVS: http://opencircuitdesign.com/netgen/
- SkyWater SKY130 PDK: https://github.com/google/skywater-pdk

