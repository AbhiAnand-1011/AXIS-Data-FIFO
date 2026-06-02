# AXI4-Stream Data FIFO

A fully verified, cycle-accurate Data Mover IP block written in Verilog. This project implements a custom synchronous circular buffer (FIFO) encapsulated within an industry-standard AXI4-Stream wrapper, allowing it to seamlessly bridge data transfers between high-speed masters and slower receiving slaves on modern SoC architectures.

## Architecture & Features

* **Core Engine:** Custom Synchronous FIFO with independent read/write pointers and combinational empty/full flag logic.
* **AXI4-Stream Protocol:** Fully compliant `tvalid` and `tready` handshake translation on both Slave (receiving) and Master (transmitting) interfaces.
* **Hardware Tracking Logic:**
  * `data_count [4:0]`: Real-time tracking of words currently held in the elastic buffer.
  * `transfer_complete`: A sticky status flag that latches high upon successful completion of a 4-word burst transfer.

## Directory Structure

* `/rtl` - Synthesizable Verilog design sources (`sync_fifo.v`, `axi_stream_wrapper.v`).
* `/tb` - Testbenches and Vivado Waveform Configuration files (`axi_stream_wrapper_tb.v`, `axi_stream_wrapper_tb_behav.wcfg`).
* `/docs` - Project documentation and simulation waveforms.

## Verification & Simulation

This IP was rigorously tested using Vivado Behavioral Simulation. The testbench verifies:
1. Clean startup and reset behavior.
2. Zero-stall cycle data absorption during active master/slave handshakes.
3. Accurate real-time data counting during simultaneous read/write operations.

<img width="1550" height="390" alt="image" src="https://github.com/user-attachments/assets/1578445c-b632-4f9f-84d0-7a90cf5b5c45" />
