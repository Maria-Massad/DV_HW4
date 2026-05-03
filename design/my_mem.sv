module my_mem(mem_if.dut_mp mif);

    // Declare a 9-bit associative array using the logic data type
    logic [8:0] mem_array [logic [15:0]];

    always @(posedge mif.clk) begin
        if (mif.write)
            mem_array[mif.address] = {^mif.data_in, mif.data_in};
        else if (mif.read) begin
            if (mem_array.exists(mif.address))
                mif.data_out = mem_array[mif.address];
            else
                mif.data_out = 9'b0;
        end
    end

endmodule
