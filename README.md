# 4:1 Multiplexer in Verilog with Self-Checking Testbench

## Overview
This project implements a **4-to-1 Multiplexer (MUX)** in Verilog HDL along with a **self-checking testbench** for functional verification.

A 4:1 MUX selects one of four input lines and forwards it to the output based on the value of the select lines.

---

## Truth Table

| Select (sel) | Output (y) |
|--------------|------------|
| 00 | i[0] |
| 01 | i[1] |
| 10 | i[2] |
| 11 | i[3] |

---

## Project Structure

```text
├── mux4to1.v          # RTL design of 4:1 MUX
├── tb_mux4to1.v       # Self-checking testbench
└── README.md