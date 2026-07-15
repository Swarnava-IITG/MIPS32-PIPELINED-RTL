# 32-bit Pipelined MIPS CPU Core

![Language](https://img.shields.io/badge/language-Verilog-blue)
![Architecture](https://img.shields.io/badge/architecture-MIPS32-orange)

A 32-bit MIPS processor built from scratch in Verilog. It features a 5-stage pipeline with built-in data forwarding, early branch resolution, hazard detection to prevent instruction collisions, and standard byte-addressed memory.
---

## ⚙️ Core Architecture Highlights

* **5-Stage Pipeline:** Implements the standard Instruction Fetch, Decode, Execute, Memory, and Write-Back (IF/ID/EX/MEM/WB) datapath.
* **Dynamic Hazard Resolution:** A custom Hazard Detection Unit physically monitors pipeline stages and injects stalls (`NOP`s) and flushes to automatically resolve control-data collisions, including Load-Use, Branch-ALU, and Branch-Load hazards.
* **Data Forwarding Network:** Eliminates unnecessary clock cycle stalls by dynamically routing data from the MEM and WB stages directly back to the ALU and Branch comparators. 
* **Early Branch Resolution:** Branch logic and target calculation are shifted into the Decode (ID) stage, successfully reducing the branch penalty to a single clock cycle.
* **Byte-Addressed Memory:** Fully refactored to support industry-standard byte addressing, scaled memory offsets, and jump concatenation, enabling compatibility with standard MIPS binaries.

---

## 📂 Repository Structure

```text
MIPS32/
│
├── architecture/
│   └── mips32_architecture.png       # High-level datapath diagram
│
├── rtl/                              # Synthesizable RTL Verilog Modules
│   ├── alu_and_muxes/                # Combinational logic (ALU, MUXes, Sign Extension)
│   ├── core_stages/                  # Main pipeline stage modules (IF, ID, EX, MEM, WB)
│   ├── hazard_control/               # Hazard detection, forwarding, and branch resolution
│   ├── inter_stage_regs/             # Pipeline boundary registers (e.g., if_id_reg)
│   ├── memory/                       # Instruction ROM, Data RAM, and 32x32 Register Bank
│   └── mips32.v                      # Top-level wrapper
│
├── test_benches/                     # Simulation Testbenches
│   ├── fibonacci.txt                 # Assembly instructions/machine code for Fibonacci sequence
│   ├── tb_fibonacci.v                # Verification suite running the Fibonacci algorithm
│   └── tb_hazard_verification.v      # Verification suite for data/control collisions
│
├── waveforms/                        # Exported waveform proofs
│   ├── fibonacchi_waveform.png
│   └── hazard_triggering.png
│
├── .gitignore
└── README.md
```
---

## 🌊 Sample Waveform

<img width="1920" height="1080" alt="hazard_triggering" src="https://github.com/user-attachments/assets/1c5e00b9-2644-4802-bb88-06b1aa2433a4" />
