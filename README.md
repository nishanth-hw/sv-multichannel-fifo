# Multi-Channel Synchronous FIFO (SystemVerilog)

A parameterized 4-channel synchronous FIFO buffer implemented in SystemVerilog using packages, interfaces, modports, and 2D unpacked memory arrays.

## Files
- mcfifo_pkg.sv — Parameters and custom type definitions (data_t, ch_id_t, lag_t, ptr_lap_t)
- ifo_if.sv — Bus interface with dut and 	b modports
- multichannel_fifo.sv — Synthesizable multi-channel FIFO RTL
- 	b_multichannel_fifo.sv — Self-checking directed testbench
