# 🔀 1x3 Router Verification — UVM Testbench

A complete **Universal Verification Methodology (UVM)** based functional verification environment for a **1-input, 3-output (1x3) packet router** design.

## 📌 Overview
This project implements a structured UVM testbench to verify the functional correctness of a 1x3 router RTL design. The router accepts packets on a single input port and routes them to one of three output ports based on the address field in the packet header.

## 🧩 Verification Architecture
- **UVM Environment** — Top-level env integrating all agents and scoreboard
- **Input Agent** — Driver + Monitor + Sequencer for the input port
- **Output Agents (x3)** — Monitors on each of the 3 output ports
- **Scoreboard** — Checks routing logic and data integrity
- **Coverage Collector** — Functional coverage for routing paths and packet types
- **Sequences & Tests** — Directed and constrained-random test scenarios

## ✅ Test Scenarios
- Reset and initialization check
- Packet routing to all three output ports
- Back-to-back packet transfers
- FIFO full and overflow conditions
- Error packet handling
- Constrained random regression

## 🛠️ Tools & Technologies
- **Language:** SystemVerilog
- **Methodology:** UVM 1.2
- **Simulator:** QuestaSim / VCS / Xcelium

## 📁 Project Structure
```
├── rtl/          # 1x3 Router DUT
├── tb/
│   ├── env/      # UVM Environment
│   ├── agent/    # Input & Output Agents
│   ├── seq/      # Sequences
│   └── test/     # Test classes
├── sim/          # Run scripts & Makefile
└── docs/         # Architecture diagrams
```

## 🚀 How to Run
```bash
cd sim/
make run TEST=router_sanity_test
```
