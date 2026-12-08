# Architecture & Protocol Reference

## System Components

1. **MCP Server (`src/index.ts`)**: Exposes 11 tools and 3 resources over `stdio`. All file paths are validated against allowed workspace roots (`OPENPLC_WORKSPACE_ROOT` and `FACTORYIO_MY_SCENES_DIR`) via `assertContainedPath` in `src/config.ts`.
2. **Ladder DSL Compiler (`src/openplc/ladder-builder.ts`)**:
   - Translates declarative rung specifications (`contact`, `coil`, `parallel`, `block`) into OpenPLC Editor v4 `.ld` JSON nodes/edges.
   - Prevents excessive context bloat via `summarizeLadderPouFile` (`read_dsl`).
3. **OpenPLC CLI & Live Debugger (`src/openplc/cli-runner.ts`, `src/openplc/debug-socket.ts`)**:
   - Invokes `openplc-cli --json` for project creation, compilation, Runtime v4 upload (`:8443`), and bounded simulation.
   - Communicates with persistent debug sessions over NDJSON Unix domain sockets.
   - Variable naming rule in OpenPLC Runtime v4 debug maps: globals use `Config0:<VarName>`, POU locals use `<pouName>:<VarName>`.
4. **Factory I/O Scene Builder (`src/factoryio/scene-builder.ts`)**:
   - Builds scenes from scratch using the 67 prefabs in `src/factoryio/prefab-catalog.json`, or clones and extends existing `.factoryio` scenes (`baseScenePath`, `emitterParts`, `clearForcedValues`).
   - Re-indexes `<Object>` I/O pin addresses sequentially per pin kind, preserves scene `<Camera>`, sets `CurrentDriver="64"` (`ModbusTCPClient`), `ReadCoils="True"`, `ReadHoldingRegisters="True"`, and configures `PointIOOffset`.
5. **Factory I/O Runtime Control & Visual Capture (`src/factoryio/runtime-controller.ts`, `src/factoryio/screen-capture.ts`)**:
   - Writes `auto.cfg` to load `.factoryio` scenes in Run mode with Modbus TCP Client auto-connect (`127.0.0.1:502`).
   - Controls and inspects live tags over HTTP (`127.0.0.1:7410`, including GET-with-body endpoints via `node:http`).
   - Captures X11 Factory I/O window screenshots via `xdotool` and `maim`.

## OpenPLC Runtime v4 Modbus Buffer Layout

`src/openplc/io-contract.ts` generates `devices/configuration.json` and `devices/servers/modbus_tcp.json` (`modbus-tcp`, interface `0.0.0.0`, port `502`, slave ID `1`, `coils.qxBits: 64`, `holdingRegisters.qwCount: 32`):

- **Coils `0..31` (`%QX0.0 .. %QX3.7`)** → Factory I/O `BitOutput0..31` (`BitOutputOffset = 0`)
- **Coils `32..63` (`%QX4.0 .. %QX7.7`)** → Factory I/O `BitInput0..31` (`BitInputOffset = 32`)
- **Holding Registers `0..15` (`%QW0 .. %QW15`)** → Factory I/O `NumericOutput0..15` (`NumericOutputOffset = 0`)
- **Holding Registers `16..31` (`%QW16 .. %QW31`)** → Factory I/O `NumericInput0..15` (`NumericInputOffset = 16`)
