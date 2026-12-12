module multichannel_fifo (
    fifo_if.dut bus
);
    import mcfifo_pkg::*;
    data_t    shared_mem [0:CH_NUM-1][0:CH_DEPTH-1];
    ptr_lap_t wr_ptr     [0:CH_NUM-1];
    ptr_lap_t rd_ptr     [0:CH_NUM-1];

    always_comb begin
        for (int ch = 0; ch < CH_NUM; ch = ch + 1) begin
            bus.full[ch] = (wr_ptr[ch][CH_ADDR_WIDTH] != rd_ptr[ch][CH_ADDR_WIDTH]) && (wr_ptr[ch][CH_ADDR_WIDTH-1:0] == rd_ptr[ch][CH_ADDR_WIDTH-1:0]);
            bus.empty[ch] = (wr_ptr[ch] == rd_ptr[ch]);
        end
    end

    always_ff @(posedge bus.clk or negedge bus.rst_n) begin
        if (!bus.rst_n) begin
            bus.dout <= '0;
            for (int i = 0; i < CH_NUM; i = i + 1) begin
                wr_ptr[i] <= '0;
                rd_ptr[i] <= '0;
            end
        end else begin
            if (bus.wr_en && !bus.full[bus.wr_ch]) begin
                shared_mem[bus.wr_ch][wr_ptr[bus.wr_ch][CH_ADDR_WIDTH-1:0]] <= bus.din;
                wr_ptr[bus.wr_ch] <= wr_ptr[bus.wr_ch] + 1'b1;
            end
            if (bus.rd_en && !bus.empty[bus.rd_ch]) begin
                bus.dout <= shared_mem[bus.rd_ch][rd_ptr[bus.rd_ch][CH_ADDR_WIDTH-1:0]];
                rd_ptr[bus.rd_ch] <= rd_ptr[bus.rd_ch] + 1'b1;
            end
        end
    end
endmodule