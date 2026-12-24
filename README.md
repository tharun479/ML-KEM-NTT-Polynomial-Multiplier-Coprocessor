# 🚀 ML-KEM NTT Polynomial Multiplier Coprocessor

<p align="center">

**A hardware-accelerated NTT polynomial multiplier for post-quantum cryptography, featuring optimized modular arithmetic, AXI4-Lite interfacing, DMA-based data transfer, and RISC-V SoC integration on the Digilent Zybo Z7-10 FPGA.**

<br>

<img src="https://img.shields.io/badge/HDL-Verilog-blue?style=for-the-badge&logo=verilog" />
<img src="https://img.shields.io/badge/Standard-NIST%20FIPS%20203-green?style=for-the-badge" />
<img src="https://img.shields.io/badge/Architecture-NTT-orange?style=for-the-badge" />
<img src="https://img.shields.io/badge/Processor-PicoRV32-red?style=for-the-badge" />
<img src="https://img.shields.io/badge/FPGA-Zybo%20Z7--10-purple?style=for-the-badge" />
<img src="https://img.shields.io/badge/Tool-Vivado-blue?style=for-the-badge" />

</p>

---

## 📌 Overview

Post-quantum cryptographic algorithms perform computationally intensive polynomial arithmetic operations. In ML-KEM (formerly CRYSTALS-Kyber), **Number Theoretic Transform (NTT)** is used to accelerate polynomial multiplication over a finite field.

This project implements a **hardware NTT Polynomial Multiplier Coprocessor** following the arithmetic parameters of the NIST FIPS 203 ML-KEM standard.

The design incorporates optimized modular arithmetic, a pipelined dual-mode Cooley-Tukey (CT) / Gentleman-Sande (GS) butterfly unit, and BRAM-based polynomial storage.

The accelerator is integrated into a processor-based architecture using **PicoRV32 RISC-V**, AXI4-Lite communication, DMA, and interrupt handling, with FPGA implementation on the **Digilent Zybo Z7-10**.

---

## ⭐ Key Features

| Feature | Description |
| :--- | :--- |
| 🔢 **NTT / INTT** | Forward CT and inverse GS transformations |
| ⚡ **Barrett Reduction** | Optimized modular multiplication |
| 🦋 **Pipelined Butterfly** | Dual-mode CT/GS butterfly processing |
| 🧮 **Base Multiplication** | ML-KEM polynomial base multiplication |
| 💾 **BRAM Architecture** | On-chip polynomial and scratch storage |
| 🔌 **AXI4-Lite** | Memory-mapped coprocessor interface |
| 🚀 **DMA** | Hardware-assisted data transfers |
| 🔔 **Interrupt Controller** | Processor notification on completion |
| 🧠 **RISC-V Integration** | PicoRV32-based SoC architecture |
| 🔬 **Formal Verification** | NuSMV and SymbiYosys verification |
| 🖥️ **FPGA Implementation** | Zybo Z7-10 hardware deployment |

---

## 🏗️ System Architecture

The design supports two processor-based configurations:

- **Standalone PL SoC:** PicoRV32 processor, NTT coprocessor, BRAM, UART, and ILA debug support.
- **Zynq Hybrid SoC:** Zynq Processing System integration with AXI-based communication, mailbox, DMA, and interrupt handling.


---

## 🧮 NTT Polynomial Multiplication

The accelerator implements polynomial multiplication using the NTT-based approach.

```text
       Input Polynomials
             │
        ┌────┴────┐
        ▼         ▼
     NTT(f)    NTT(g)
        │         │
        └────┬────┘
             ▼
       Base Multiplication
             │
             ▼
          INTT
             │
             ▼
      Output Polynomial
```

The design uses:

- Cooley-Tukey (CT) butterfly for forward NTT.
- Gentleman-Sande (GS) butterfly for inverse NTT.
- Barrett reduction for modular arithmetic.
- Precomputed twiddle factors stored in ROM.
- Embedded inverse NTT scaling.

### Design Parameters

| Parameter | Value |
| :--- | :--- |
| Standard | NIST FIPS 203 |
| Polynomial Degree | 256 |
| Modulus (\(q\)) | 3329 |
| Primitive Root (\(\zeta\)) | 17 |
| Inverse Degree (\(n^{-1}\)) | 3303 |
| Transform | 7-layer NTT / INTT |
| HDL | Verilog |

---

## ⚡ Hardware Optimizations

- **Optimized Barrett Reduction:** Uses a shift-add implementation of multiplication by the modulus to reduce DSP resource requirements.
- **Pipelined Butterfly Processing:** A shared dual-mode CT/GS butterfly processing unit supports forward and inverse transformations.
- **Initiation Interval of 1:** Pipelined butterfly datapath supports one operation per cycle after pipeline filling.
- **Ping-Pong BRAM:** Scratch-memory organization supports collision-free butterfly processing.
- **Embedded INTT Scaling:** Integrates inverse-degree multiplication into the final INTT layer to eliminate a separate scaling pass.

---

## 📈 Performance Highlights

<details>
<summary><b>View FPGA performance and verification results</b></summary>

| Metric | Result |
| :--- | :--- |
| Target FPGA | Xilinx Zynq-7000 XC7Z010 |
| Clock Frequency | 100 MHz |
| Forward NTT | 940 cycles |
| Inverse NTT | 943 cycles |
| Polynomial Multiplication | 6,677 cycles |
| Hardware Latency | 66.77 µs |
| Software Baseline | 283,212 cycles |
| Reported Speedup | 42.4× |
| LUTs (Coprocessor Core) | 1,105 |
| Flip-Flops | 961 |
| DSP48E1 | 18 |
| Block RAM | 6 RAMB18E1 |
| Timing WNS | +0.822 ns |

*Resource and timing figures refer to the standalone coprocessor implementation unless otherwise specified.*

</details>

---

## 🧪 Verification

The design was verified through RTL simulation, randomized regression, formal verification, and FPGA hardware testing.

- ✅ Arithmetic unit testing with 30,014 test cases.
- ✅ Butterfly verification with 2,005 test cases.
- ✅ Forward NTT and inverse NTT round-trip verification.
- ✅ Polynomial multiplication against NIST FIPS 203 test vectors.
- ✅ 100 randomized polynomial-pair regression (25,600 coefficients).
- ✅ AXI4-Lite register and interrupt verification.
- ✅ Hybrid SoC simulation with DMA and interrupt handling.
- ✅ NuSMV model checking.
- ✅ SymbiYosys formal verification.
- ✅ FPGA implementation and on-chip ILA validation.

---

## 🖥️ FPGA Implementation

| Parameter | Specification |
| :--- | :--- |
| FPGA Board | Digilent Zybo Z7-10 |
| FPGA Family | Xilinx Zynq-7000 |
| Device | XC7Z010CLG400-1 |
| HDL | Verilog |
| EDA Tool | AMD/Xilinx Vivado |
| Processor | PicoRV32 |
| Clock Target | 100 MHz |



The project includes generated FPGA bitstreams for the standalone SoC and Zynq hybrid architecture.

---

## 📁 Project Structure

```text
NTT-Polynomial-Multiplier-Coprocessor/
│
├── rtl/
│   ├── arithmetic/       # Modular arithmetic and basemul
│   ├── butterfly/        # CT/GS butterfly unit
│   ├── ntt/              # NTT engine and address generation
│   ├── memory/           # Polynomial BRAM and twiddle ROM
│   ├── axi/               # AXI4-Lite coprocessor interface
│   ├── dma/               # DMA controller
│   ├── interrupt/         # Interrupt controller
│   ├── soc/               # PicoRV32 and SoC integration
│   └── mlkem_coprocessor_top.v
│
├── tb/
│   ├── unit/              # Unit testbenches
│   ├── integration/       # Integration testbenches
│   ├── regression/        # 100-vector regression
│   └── vectors/           # Test vectors
│
├── formal/
│   ├── nusmv/
│   └── symbiyosys/
│
├── hls/                   # HLS butterfly exploration
├── scripts/               # Simulation and implementation scripts
├── constraints/           # FPGA constraints
├── results/               # Timing, utilization and verification results
├── report_pics/           # Architecture and implementation figures
├── bitstream/              # Generated FPGA artifacts
├── docs/                   # Architecture and verification reports
│
└── README.md
```

---

## 🛠️ Technologies Used

<p align="center">

<img src="https://img.shields.io/badge/Verilog-HDL-blue?style=flat-square" />
<img src="https://img.shields.io/badge/RISC--V-PicoRV32-red?style=flat-square" />
<img src="https://img.shields.io/badge/FPGA-Zynq--7000-purple?style=flat-square" />
<img src="https://img.shields.io/badge/Vivado-AMD-green?style=flat-square" />
<img src="https://img.shields.io/badge/Python-Verification-yellow?style=flat-square" />
<img src="https://img.shields.io/badge/SymbiYosys-Formal-orange?style=flat-square" />
<img src="https://img.shields.io/badge/NuSMV-Model%20Checking-blue?style=flat-square" />

</p>

---

## 🚀 Hardware Demo

The repository includes a Python-based UART interface for interacting with the FPGA implementation.

Example:

```bash
python scripts/live_demo.py --port auto
```

Run the 100-vector hardware regression:

```bash
python scripts/live_demo_100.py --port auto
```

Refer to `Demo.txt` for additional demonstration commands.

---

## 📚 References

1. NIST, [FIPS 203 – Module-Lattice-Based Key-Encapsulation Mechanism Standard](https://csrc.nist.gov/pubs/fips/203/final).
2. Chiu and Parhi, IEEE TCAS-I (2024) – Barrett modular reduction optimization.
3. [PicoRV32 RISC-V Processor](https://github.com/YosysHQ/picorv32).

---

## 👨‍💻 Authors

**Team Members**

- BANOTH THARUN
- KAUSHAL KUMAR

B.Tech – Microelectronics & VLSI  
IIT Mandi

---

<p align="center">

### ⭐ If you find this project interesting, consider starring the repository!

**Built with Verilog • RISC-V • FPGA • Post-Quantum Cryptography**

</p>
