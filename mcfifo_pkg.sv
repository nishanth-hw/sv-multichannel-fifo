package mcfifo_pkg;
    parameter int CH_NUM = 4;
    parameter int CH_DEPTH = 16;
    parameter int CH_ADDR_WIDTH = $clog2(CH_DEPTH);
    parameter int CH_ID_WIDTH = $clog2(CH_NUM);
    parameter int DATA_WIDTH = 8;

    typedef logic [DATA_WIDTH-1:0] data_t;
    typedef logic [CH_ID_WIDTH-1:0] ch_id_t;
    typedef logic [CH_ADDR_WIDTH:0] ptr_lap_t;
    typedef logic [CH_NUM-1:0] flag_t;
endpackage