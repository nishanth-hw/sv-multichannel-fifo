`timescale 1ns/1ps

module tb_multichannel_fifo;
    import mcfifo_pkg::*;

    logic clk = 0;
    logic rst_n = 0;

    always #5 clk = ~clk;

    fifo_if bus (.clk(clk), .rst_n(rst_n));
    multichannel_fifo dut (.bus(bus.dut));

    initial begin
        $dumpfile("mcfifo.vcd");
        $dumpvars(0, tb_multichannel_fifo);

        // Reset
        bus.wr_en = 0; bus.wr_ch = 0; bus.din = 0;
        bus.rd_en = 0; bus.rd_ch = 0;
        #20 rst_n = 1;

        // Write 16 bytes into Channel 0 to test full & lap bit
        for (int k = 0; k < CH_DEPTH; k++) begin
            @(negedge clk);
            bus.wr_en = 1;
            bus.wr_ch = 2'd0;
            bus.din = 8'hA0 + data_t'(k);
            @(posedge clk);
        end
        @(negedge clk);
        bus.wr_en = 0;

        // Checking full flag in terminal
        #1 $display("After 16 writes -> full[0] = %b (Expected 1)", bus.full[0]);

        // Reading 16 bytes back from Channel 0
        for (int k = 0; k < CH_DEPTH; k++) begin
            @(negedge clk);
            bus.rd_en = 1;
            bus.rd_ch = 2'd0;
            @(posedge clk);
            #1 $display("Read[%0d] = 0x%02h", k, bus.dout);
        end
        @(negedge clk);
        bus.rd_en = 0;

        // Check empty flag in terminal
        #1 $display("After 16 reads -> empty[0] = %b (Expected 1)", bus.empty[0]);

        #20 $finish;
    end
endmodule