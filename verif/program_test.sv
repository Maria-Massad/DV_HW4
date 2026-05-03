`include "mem_pkg.sv"

program test(mem_if mif);
    import mem_pkg::*;

    // Three queues
    Transaction gen_queue[$];
    Transaction drv_mon_queue[$];  // driver -> monitor handoff
    Transaction mon_queue[$];      // monitor -> checker

    // Task 1: Generate transactions and push to gen_queue
    task generator(int num_transactions);
        Transaction t;
        repeat(num_transactions) begin
            t = new();
            gen_queue.push_back(t.copy());
        end
    endtask

    // Task 2: Drive signals only
    task driver();
        Transaction t;
        while(gen_queue.size() > 0) begin
            t = gen_queue.pop_front();

            // Write transaction
            @(mif.cb);
            mif.cb.write   <= 1;
            mif.cb.read    <= 0;
            mif.cb.address <= t.address;
            mif.cb.data_in <= t.data_in;
            t.expected_data = {^t.data_in, t.data_in};

            // Deassert write
            @(mif.cb);
            mif.cb.write <= 0;
            mif.cb.read  <= 0;

            // Read transaction
            @(mif.cb);
            mif.cb.read    <= 1;
            mif.cb.write   <= 0;
            mif.cb.address <= t.address;

            // DUT captures read on this posedge
            @(mif.cb);
            mif.cb.read <= 0;

            // Hand off to monitor
            drv_mon_queue.push_back(t.copy());
        end
    endtask

    // Task 3: Monitor - collect data_out and push to mon_queue
    task monitor();
        Transaction t;
        repeat(10) begin
            // Wait for driver to hand off a transaction
            wait(drv_mon_queue.size() > 0);
            t = drv_mon_queue.pop_front();

            // Wait one cycle for data_out to be valid
            @(mif.cb);
            t.data_out = mif.cb.data_out;
            t.print_data_out();

            // Push to checker queue
            mon_queue.push_back(t.copy());
        end
    endtask

    // Task 4: Checker - compare expected vs actual
    task checker();
        Transaction t;
        while(mon_queue.size() > 0) begin
            t = mon_queue.pop_front();
            t.check();
        end
        Transaction::print_error();
    endtask

    // Main initial block
    initial begin
        // Initialize all signals
        mif.cb.write   <= 0;
        mif.cb.read    <= 0;
        mif.cb.data_in <= 0;
        mif.cb.address <= 0;

        // Wait a few cycles before starting
        repeat(2) @(mif.cb);

        // Generate transactions
        generator(10);

        // Run driver and monitor in parallel
        fork
            driver();
            monitor();
        join

        // Check results
        checker();

        $finish;
    end

endprogram
