`include "design/mem_if.sv"
`include "design/my_mem.sv"
`include "verif/program_test.sv"

module top;

    // Clock generation: 10MHz = 100ns period
    logic clk;
    initial clk = 0;
    always #50 clk = ~clk;

    // Instantiate interface
    mem_if mif(clk);

    // Instantiate DUT
    my_mem dut(mif.dut_mp);

    // Instantiate program block
    test t1(mif);

    // Waveform dump
    initial begin
    $dumpfile("waves.vcd");
    $dumpvars(0);
    end

endmodule
