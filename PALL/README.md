# 7-Segment Display Controller in Verilog

A simple and synthesizable **7-Segment Display Controller** designed using Verilog HDL.

This project converts a **4-bit hexadecimal input** into the corresponding 7-segment display pattern. It supports hexadecimal values from **0 to F** and is designed for a **common-cathode, active-high 7-segment display**.

The design is verified using a Verilog testbench and can be analyzed using GTKWave.

---

## Features

* Verilog HDL implementation
* 4-bit hexadecimal input
* Supports digits `0–9`
* Supports hexadecimal characters `A–F`
* Common-cathode display support
* Active-high segment control
* Combinational logic design
* Synthesizable RTL
* Verilog testbench
* Icarus Verilog simulation
* GTKWave waveform analysis

---

## 7-Segment Display

A standard 7-segment display consists of seven LEDs named:

```text
        a
       ---
    f |   | b
       -g-
    e |   | c
       ---
        d
```

The output signal is defined as:

```text
seg[6:0] = {a,b,c,d,e,f,g}
```

For a common-cathode display:

```text
1 = Segment ON
0 = Segment OFF
```

---

## Hexadecimal Mapping

| Input | Display | `{a,b,c,d,e,f,g}` |
| ----- | ------- | ----------------- |
| `0`   | 0       | `1111110`         |
| `1`   | 1       | `0110000`         |
| `2`   | 2       | `1101101`         |
| `3`   | 3       | `1111001`         |
| `4`   | 4       | `0110011`         |
| `5`   | 5       | `1011011`         |
| `6`   | 6       | `1011111`         |
| `7`   | 7       | `1110000`         |
| `8`   | 8       | `1111111`         |
| `9`   | 9       | `1111011`         |
| `A`   | A       | `1110111`         |
| `B`   | b       | `0011111`         |
| `C`   | C       | `1001110`         |
| `D`   | d       | `0111101`         |
| `E`   | E       | `1001111`         |
| `F`   | F       | `1000111`         |

---

## Block Diagram

```text
             ┌───────────────────┐
data[3:0] ──►│                   │
             │  7-Segment        │
             │  Decoder          │
             │                   │
             └─────────┬─────────┘
                       │
                       ▼
                  seg[6:0]
                       │
                       ▼
                ┌─────────────┐
                │ 7-Segment   │
                │   Display   │
                └─────────────┘
```

---

## Project Structure

```text
7-segment-display-controller/
│
├── rtl/
│   └── seven_segment.v
│
├── tb/
│   └── seven_segment_tb.v
│
├── simulation/
│   └── seven_segment.vcd
│
└── README.md
```

---

## Inputs and Outputs

### Input

| Signal |  Width | Description                       |
| ------ | -----: | --------------------------------- |
| `data` | 4 bits | Hexadecimal input from `0` to `F` |

### Output

| Signal |  Width | Description                       |
| ------ | -----: | --------------------------------- |
| `seg`  | 7 bits | Segment control `{a,b,c,d,e,f,g}` |

---

## How It Works

The controller uses combinational logic to decode the 4-bit input.

For example, when:

```text
data = 4'b0000
```

the display shows:

```text
0
```

The corresponding segment pattern is:

```text
seg = 7'b1111110
```

For:

```text
data = 4'b1000
```

the display shows:

```text
8
```

Since all seven segments are ON:

```text
seg = 7'b1111111
```

---

## Example

### Input

```text
data = 4'h5
```

### Output

```text
seg = 7'b1011011
```

Display:

```text
       ---
      |
       ---
          |
       ---
```

---

## Simulation

### Required Tools

* Icarus Verilog
* GTKWave

### Compile

From the project root:

```bash
iverilog -o seven_segment_sim rtl/seven_segment.v tb/seven_segment_tb.v
```

### Run

```bash
vvp seven_segment_sim
```

### View Waveform

```bash
gtkwave seven_segment.vcd
```

---

## Expected Output

```text
----------------------------------------
     7-SEGMENT DISPLAY CONTROLLER
----------------------------------------
Data | Segments {a,b,c,d,e,f,g}
----------------------------------------
  0  |    1111110
  1  |    0110000
  2  |    1101101
  3  |    1111001
  4  |    0110011
  5  |    1011011
  6  |    1011111
  7  |    1110000
  8  |    1111111
  9  |    1111011
  A  |    1110111
  B  |    0011111
  C  |    1001110
  D  |    0111101
  E  |    1001111
  F  |    1000111
----------------------------------------
       SIMULATION COMPLETE
----------------------------------------
```

---

## Waveform Verification

The GTKWave simulation contains:

```text
data
seg
```

As `data` changes from `0` to `F`, the `seg[6:0]` output changes according to the hexadecimal decoding table.

Example:

```text
data = 0
seg  = 1111110

data = 1
seg  = 0110000

data = 2
seg  = 1101101

...

data = F
seg  = 1000111
```

---

## Applications

7-segment displays are commonly used in:

* Digital clocks
* Counters
* Frequency meters
* Digital voltmeters
* Calculators
* Electronic scoreboards
* FPGA development boards
* Embedded systems
* Digital measurement systems
* Elevator displays

---

## Learning Outcomes

This project demonstrates practical knowledge of:

* Verilog HDL
* Combinational logic
* Case statements
* Decoder design
* Digital display interfacing
* Hexadecimal representation
* RTL design
* Testbench development
* Simulation
* GTKWave waveform analysis
* FPGA-oriented design

---

## Future Improvements

Possible extensions include:

1. 4-digit 7-segment display
2. Multiplexed display control
3. Clock divider
4. Decimal counter
5. Hexadecimal counter
6. Stopwatch
7. Digital clock
8. Seven-segment scrolling display
9. Common-anode support
10. FPGA board implementation

---

## FPGA Implementation

The design can be connected directly to an FPGA development board with a compatible 7-segment display.

Typical connections:

```text
FPGA             7-Segment Display

seg[6]  ────────► a
seg[5]  ────────► b
seg[4]  ────────► c
seg[3]  ────────► d
seg[2]  ────────► e
seg[1]  ────────► f
seg[0]  ────────► g
```

> Pin assignments depend on the FPGA development board being used. Always check the board's official pinout before connecting hardware.

---

## Tools Used

| Tool           | Purpose           |
| -------------- | ----------------- |
| Verilog HDL    | RTL Design        |
| Icarus Verilog | Simulation        |
| GTKWave        | Waveform Analysis |
| Git            | Version Control   |
| GitHub         | Project Hosting   |

---
