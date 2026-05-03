interface mem_if(input logic clk);
    logic        write;
    logic        read;
    logic [7:0]  data_in;
    logic [15:0] address;
    logic [8:0]  data_out;

    // Clocking block for testbench (posedge clk)
    clocking cb @(posedge clk);
        default input #1;
        output write, read, data_in, address;
        input  data_out;
    endclocking

    // Checker: prevent simultaneous read and write
    property no_sim_rw;
        @(posedge clk) not (write && read);
    endproperty

    assert property(no_sim_rw)
        else $error("ERROR: read and write asserted at the same time!");

    // Modport for DUT (no clocking block)
    modport dut_mp (
        input  clk,
        input  write,
        input  read,
        input  data_in,
        input  address,
        output data_out
    );

endinterface
