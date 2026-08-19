Parking Light Controller using Verilog

 Description

This project implements a simple Parking Light Controller using Verilog HDL.

The controller operates two lights:

- Entry Light
- Exit Light

When a vehicle is detected at the entry sensor, the entry light turns ON.
When a vehicle is detected at the exit sensor, the exit light turns ON.

When the corresponding sensor becomes LOW, the light turns OFF on the next clock cycle.

 Features

- Entry vehicle detection
- Exit vehicle detection
- Entry light control
- Exit light control
- Synchronous light control
- Active-high reset
- Verilog testbench

 Files

- `parking_light_controller.v` - Main Verilog design
- `parking_light_controller_tb.v` - Testbench
- `README.md` - Project documentation

Inputs

| Signal | Description |
|--------|-------------|
| `clk` | System clock |
| `reset` | Active-high reset |
| `car_entry` | Entry vehicle sensor |
| `car_exit` | Exit vehicle sensor |

 Outputs

| Signal | Description |
|--------|-------------|
| `entry_light` | Entry light control |
| `exit_light` | Exit light control |

 Truth Table

| Car Entry | Car Exit | Entry Light | Exit Light |
|-----------|----------|-------------|------------|
| 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 |

