package mem_pkg;

    class Transaction;
        // Class variables
        rand logic [15:0] address;
        rand logic [7:0]  data_in;
        logic [8:0]       data_out;
        logic [8:0]       expected_data;

        // Static error counter (shared across all objects)
        static int error = 0;

        // Custom constructor: randomizes address and data_in
        function new();
            assert(this.randomize());
        endfunction

        // Print data_out with timestamp
        function void print_data_out();
            $display("[%0t] data_out = %0h", $time, data_out);
        endfunction

        // Static function: print error count with timestamp
        static function void print_error();
            $display("[%0t] Total errors = %0d", $time, error);
        endfunction

        // Check expected vs actual, increment error if mismatch
        function void check();
            if (data_out !== expected_data) begin
                $display("[%0t] MISMATCH! expected=%0h, got=%0h",
                         $time, expected_data, data_out);
                error++;
            end
        endfunction

        // Deep copy
        function Transaction copy();
            Transaction t = new();
            t.address       = this.address;
            t.data_in       = this.data_in;
            t.data_out      = this.data_out;
            t.expected_data = this.expected_data;
            return t;
        endfunction

    endclass

endpackage
