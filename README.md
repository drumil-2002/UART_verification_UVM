# UART Design & Verification (SystemVerilog + UVM)

## 📌 Overview
This project implements and verifies a **configurable UART (TX/RX)** using **SystemVerilog RTL** and a **full UVM-based verification environment**.  
The UART supports multiple baud rates, variable data lengths, optional parity, and one or two stop bits.  
The UVM testbench validates correct data transmission and reception across all supported configurations and also reports functional coverage

---

## 📁 Project Structure
rtl/ → UART design
- clk_gen
- uart_tx
- uart_rx
- uart_top

tb/ → UVM testbench
- transaction
- sequences (multiple modes)
- driver
- monitor
- scoreboard
- agent
- environment
- test
- uart_if

---

## 🧪 Verification Highlights
- **UVM-based testbench** (agent, sequencer, driver, monitor, scoreboard)
- Multiple **directed + constrained-random sequences**:
  - Random baud rates
  - Data lengths: 5 / 6 / 7 / 8 bits
  - Parity enabled / disabled (odd & even)
  - One-stop and two-stop configurations
- **Scoreboard** compares transmitted data (`tx_data`) with received data (`rx_out`)
- Reset, error conditions, and protocol correctness verified
- Total functional coverage = 90.509%
---

## ⚙️ UART Features Verified
- Baud rates: 4800 – 57600  
- Data lengths: 5 to 8 bits  
- Optional parity (odd/even)  
- 1 or 2 stop bits  
- TX/RX completion and error signaling  

---

## ⭐ Key Takeaways
- Full **UVM methodology** (config, sequences, analysis ports)
- Protocol-level verification of UART
- Scalable and reusable verification architecture
- Strong coverage of corner cases and configurations