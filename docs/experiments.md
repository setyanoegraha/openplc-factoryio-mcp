# Experiments & End-to-End Verification Log

## 1. Conveyor Smoke Demo (`examples/plc/conveyor_mcp_demo` & `examples/scenes/mcp_live_demo.factoryio`)
- Validated end-to-end MCP tool registration (11 tools, 3 resources), Ladder compilation, Runtime v4 upload (`PLC State: RUNNING`), Factory I/O `restart_scene`, live Web API tag listing, and X11 PNG screenshot capture.

## 2. Sorting Station Full (`examples/plc/sorting_station_plc` & `examples/scenes/sorting_station_full.factoryio`)
- **Features**:
  - Momentary NO `Start`, `Reset` and NC `Stop`, `Emergency stop` controls with panel indicator lights.
  - Color/material sorting via `Vision_Val` (`%QW16`): Blue (`1..3` → Sorter 1), Green (`4..6` → Sorter 2), Metal (`7..9` → Sorter 3).
  - Enabled Metal parts on emitter via `emitterParts` and added a 4th `DigitalDisplay` (`Counter Total`, `%QW3`) to the `ElectricSwitchboard`.
- **Verification**:
  - 39 Ladder rungs compiled (`exitCode: 0`, 96 debug leaves) and uploaded to `openplc-runtime`.
  - Live E2E confirmed synchronized per-type (`Counter 1..3`) and `Counter Total` counts, Stop/Restart, E-Stop start-blocking, and Reset zeroing across PLC and Factory I/O displays.

## 3. Automated Warehouse AS/RS 54-Slot (`examples/plc/automated_warehouse_plc` & `examples/scenes/automated_warehouse_full.factoryio`)
- **Features**:
  - 30-tag I/O contract controlling `StackerCrane` (`Target Position` INT `0..55`, `Moving X/Z`, `At Left/Middle/Right`, `Forks Left/Right`, `Lift`), 4 conveyors, `Emitter`, `Remover` (`clearForcedValues: true`), Start/Stop/E-Stop/Reset, `Auto`/`Manual` selector, and 2 added `DigitalDisplay`s (`Display Slot`, `Display Stored`).
  - 62 Ladder rungs implementing dual state machines: `Auto` (Store to slots `1..54`) and `Manual` (LIFO Retrieve to rest bay `55` and exit via `Unload Conveyor` → `Exit Conveyor` → `Remover`), with `CTUD` slot tracking (`CT_Warehouse`), strict 2-phase `Moving_X`/`Moving_Z` travel handshake, and `6s` emitter cooldown (`T_Emit_Cooldown`).
  - Scene mechanical clearances tuned: `Rack` shifted `-1` voxel (`X=266 -> X=265`) and `At Load` sensor/mirror moved `+2` voxels (`X=281 -> X=283`) with `T_Load_Settle = T#50ms` + `St_Load_Ret` conveyor interlock so pallets stop dead-center without overhanging into the crane aisle.
- **Verification**:
  - E2E run stored 4 consecutive pallets (`0 -> 1 -> 2 -> 3 -> 4`), switched to `Manual` and retrieved all 4 (`4 -> 3 -> 2 -> 1 -> 0`, `exitSeen = true`), and passed Stop, E-Stop start-blocking, and Reset zeroing (`exitCode: 0`).
