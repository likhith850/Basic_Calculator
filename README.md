# Basys3 Basic Calculator

A simple 4-bit calculator implemented in Verilog for the Digilent Basys3 FPGA board. Switches select two 4-bit operands and an operation mode; the result is displayed on the onboard LEDs.

## Overview

| Signal | Width | Description |
|---|---|---|
| `sw[3:0]` | 4-bit | Operand B |
| `sw[7:4]` | 4-bit | Operand A |
| `sw[8]` | 1-bit | Mode select bit 0 |
| `sw[9]` | 1-bit | Mode select bit 1 |
| `LED[7:0]` | 8-bit | Result output |

### Mode selection (`sw[9:8]`)

| sw[9] | sw[8] | Operation | Result |
|---|---|---|---|
| 0 | 0 | Addition | `A + B` |
| 0 | 1 | Subtraction | `A - B` |
| 1 | 0 | Multiplication | `A * B` |
| 1 | 1 | Division | `A / B` (integer) |

The design is purely combinational — no clock is required.

## Files

- `Basic_Cal.v` — Top-level calculator module
- `Basic_Cal.xdc` — Pin constraints for switches and LEDs on the Basys3

## Bug fixes from initial version

The original draft had two issues worth noting:

1. **Port case mismatch** — the module declared the input port as `sw` (lowercase) but referenced it as `SW` (uppercase) in the output assignment. Verilog is case-sensitive, so this failed to compile. Fixed by using `sw` consistently throughout.
2. **Unguarded division by zero** — `sw[7:4] / sw[3:0]` was undefined when `sw[3:0] = 0`, producing `X` in simulation and unpredictable behavior on hardware. Fixed with a ternary guard that outputs `8'hFF` when the divisor is zero.

## Known behavior (not bugs)

- **Subtraction wraparound:** if `A < B`, the result wraps using 2's complement (e.g. `2 - 5` displays as `11111101` / 253 on the unsigned LEDs, not `-3`). This is expected for unsigned LED output.
- **Division truncation:** results are integer division, truncated toward zero (e.g. `15 / 4 = 3`).



## Hardware constraints

`Basic_Cal.xdc` maps:
- `sw[9:0]` to the Basys3's ten slide switches
- `LED[7:0]` to the Basys3's eight discrete LEDs

No clock constraint is included since the design has no sequential logic.

## Building on hardware (Vivado)

1. Add `Basic_Cal.v` as a design source and `Basic_Cal.xdc` as a constraints source.
3. Run Synthesis → Implementation → Generate Bitstream.
4. Program the device and test using the switch combinations documented above.
