# SystemVerilog Multi-Channel Synchronous FIFO

Parameterized 4-channel synchronous FIFO (`CH_NUM = 4`, `CH_DEPTH = 16`, `DATA_WIDTH = 8`) built with a SystemVerilog package (`mcfifo_pkg.sv`), `modport`-partitioned interface (`fifo_if.sv`), and lap-counter full/empty pointer logic (`ptr_lap_t`).

## Simulation Waveform (Verilator + GTKWave)

![Multi-Channel FIFO Waveform](waveform.png)

## Build & Simulate

```powershell
verilator --binary --trace --trace-structs --trace-max-array 64 --timescale 1ns/1ps -j 0 -CFLAGS "-O2 -D_GLIBCXX_EXTERN_TEMPLATE=0" -LDFLAGS "-static-libstdc++ -static-libgcc" mcfifo_pkg.sv fifo_if.sv multichannel_fifo.sv tb_multichannel_fifo.sv --top-module tb_multichannel_fifo
./obj_dir/Vtb_multichannel_fifo.exe
gtkwave mcfifo.vcd
```
