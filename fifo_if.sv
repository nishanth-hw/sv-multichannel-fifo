interface fifo_if (input logic clk, input logic rst_n);
    import mcfifo_pkg::*;
    logic wr_en, rd_en;
    data_t din, dout;
    flag_t full, empty;
    ch_id_t wr_ch, rd_ch;

    modport dut (
        input  clk, rst_n, wr_en, wr_ch, din, rd_en, rd_ch,
        output dout, full, empty
    );

    modport tb (
        input  clk, rst_n, full, empty, dout,
        output wr_en, wr_ch, din, rd_en, rd_ch
    );
endinterface