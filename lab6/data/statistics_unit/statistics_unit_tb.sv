`timescale 1ns/1ps

interface statistics_if(input logic clk, input logic rst_n);
    logic clear = 0;
    logic valid_in = 0;
    logic [31:0] data_in = 0;
    logic [9:0] count;
    logic [31:0] sum, min, max;
endinterface

package statistics_tb_pkg;
    typedef struct packed {
        logic [9:0] count;
        logic [31:0] sum, min, max;
    } statistics_t;

    class transaction;
        logic clear;
        logic valid_in;
        logic [31:0] data_in;

        function new(logic clear, logic valid_in, logic [31:0] data_in);
            this.clear = clear;
            this.valid_in = valid_in;
            this.data_in = data_in;
        endfunction

        function transaction copy();
            transaction t = new(clear, valid_in, data_in);
            return t;
        endfunction
    endclass

    class driver;
        virtual statistics_if vif;
        mailbox #(transaction) requests;

        function new(virtual statistics_if vif, mailbox #(transaction) requests);
            this.vif = vif;
            this.requests = requests;
        endfunction

        task run();
            transaction t;
            forever begin
                @(negedge vif.clk);
                if (vif.rst_n !== 1'b1) begin
                    vif.clear <= 0;
                    vif.valid_in <= 0;
                    vif.data_in <= 0;
                end else if (requests.try_get(t)) begin
                    vif.clear <= t.clear;
                    vif.valid_in <= t.valid_in;
                    vif.data_in <= t.data_in;
                end else reset_data();
            end
        endtask

        task reset_data();
            vif.clear <= 0;
            vif.valid_in <= 0;
        endtask
    endclass

    class input_monitor;
        virtual statistics_if vif;
        mailbox #(transaction) inputs;

        function new(virtual statistics_if vif, mailbox #(transaction) inputs);
            this.vif = vif;
            this.inputs = inputs;
        endfunction

        task run();
            transaction t;
            forever begin
                @(posedge vif.clk);
                // Send one sample per cycle, including idle and reset cycles.
                t = new(vif.clear, vif.valid_in, vif.data_in);
                inputs.put(t);
            end
        endtask
    endclass

    class scoreboard;
        mailbox #(transaction) inputs;
        virtual statistics_if vif;
        statistics_t model;
        transaction pending;
        int checked, errors;

        function new(virtual statistics_if vif, mailbox #(transaction) inputs);
            this.vif = vif;
            this.inputs = inputs;
            model = '0;
            model.min = '1;
            pending = null;
        endfunction

        function void predict(transaction t);
            if (t.clear === 1'b1) begin
                model = '0;
                model.min = '1;
            end else if (t.valid_in === 1'b1) begin
                if (t.data_in > (32'hffff_ffff - model.sum))
                    model.sum = 32'hffff_ffff;
                else
                    model.sum = model.sum + t.data_in;
                if (model.count == 0) begin
                    model.min = t.data_in;
                    model.max = t.data_in;
                end else begin
                    if (t.data_in < model.min) model.min = t.data_in;
                    if (t.data_in > model.max) model.max = t.data_in;
                end
                if (model.count != 10'h3ff)
                    model.count = model.count + 10'd1;
            end
        endfunction

        task run();
            transaction t;
            forever begin
                inputs.get(t);
                // At this rising edge the DUT consumes the previous sample.
                if (vif.rst_n !== 1'b1) begin
                    model = '0;
                    model.min = '1;
                    pending = null;
                end else begin
                    if (pending != null) predict(pending);
                    pending = t;
                end

                // Check after the output registers and paths have settled.
                @(negedge vif.clk);
                if (vif.count !== model.count) begin
                    errors++;
                    $error("count mismatch: actual=%0d expected=%0d", vif.count, model.count);
                end
                if (vif.sum !== model.sum) begin
                    errors++;
                    $error("sum mismatch: actual=%0h expected=%0h", vif.sum, model.sum);
                end
                if (vif.min !== model.min) begin
                    errors++;
                    $error("min mismatch: actual=%0h expected=%0h", vif.min, model.min);
                end
                if (vif.max !== model.max) begin
                    errors++;
                    $error("max mismatch: actual=%0h expected=%0h", vif.max, model.max);
                end
                checked++;
            end
        endtask

        function void report();
            if (errors != 0) $fatal(1, "FAIL: errors=%0d", errors);
            $display("PASS: checked=%0d", checked);
        endfunction
    endclass

    class environment;
        mailbox #(transaction) requests;
        mailbox #(transaction) inputs;
        driver drv;
        input_monitor in_mon;
        scoreboard scb;

        function new(virtual statistics_if vif);
            requests = new();
            inputs = new();
            drv = new(vif, requests);
            in_mon = new(vif, inputs);
            scb = new(vif, inputs);
        endfunction

        task send_trans(transaction t);
            requests.put(t.copy());
        endtask

        task run();
            fork
                drv.run();
                in_mon.run();
                scb.run();
            join_none
        endtask
    endclass
endpackage

module statistics_unit_tb;
    import statistics_tb_pkg::*;

    parameter time CLK_PERIOD = 10ns;
    logic clk = 0;
    logic rst_n = 0;
    statistics_if bus(clk, rst_n);
    environment env;

    always #(CLK_PERIOD / 2) clk = ~clk;

    statistics_unit dut (
        .clk      (bus.clk),
        .rst_n    (bus.rst_n),
        .clear    (bus.clear),
        .valid_in (bus.valid_in),
        .data_in  (bus.data_in),
        .count    (bus.count),
        .sum      (bus.sum),
        .min      (bus.min),
        .max      (bus.max)
    );

`ifdef SDF_FILE
    initial begin
        $display("Annotating SDF: %s", `SDF_FILE);
        $sdf_annotate(`SDF_FILE, dut, , "sdf.log", `SDF_MTM);
    end
`endif

    task automatic drain();
        // Mailbox empty does not mean the last sample has reached the output.
        do begin
            @(negedge clk);
            #1ps;
        end while (env.requests.num() != 0);
        repeat (3) @(negedge clk);
        #1ps;
    endtask

    task automatic do_reset();
        rst_n = 0;
        repeat (20) @(negedge clk);
        #1ps;
        rst_n = 1;
    endtask

    task automatic send(logic clear, logic valid_in, logic [31:0] data_in);
        transaction t;
        t = new(clear, valid_in, data_in);
        env.send_trans(t);
    endtask

    initial begin
        env = new(bus);
        env.run();
        do_reset();

        // Ordinary accumulation and idle.
        send(0, 0, 32'hdead_beef);
        send(0, 1, 10);
        send(0, 1, 5);
        send(0, 1, 20);
        send(0, 0, 32'hffff_ffff);
        send(0, 0, 0);
        send(0, 0, 32'h0);
        send(0, 0, 0);

        // Clear priority.
        send(1, 1, 32'hffff_ffff);
        send(0, 0, 123);
        send(0, 1, 42);

        // Drain the first sequence before resetting the DUT and reference model.
        drain();
        do_reset();
        send(0, 1, 0);
        send(0, 1, 1);

        // Sum saturation.
        send(1, 0, 0);
        send(0, 1, 32'hffff_fffe);
        send(0, 1, 1);
        send(0, 1, 100);
        send(0, 0, 0);

        // Clear after sum saturation.
        send(1, 1, 32'hffff_ffff);
        send(0, 1, 32'hffff_ffff);
        send(0, 1, 0);
        send(0, 1, 7);

        // Count saturation.
        send(1, 0, 0);
        repeat (2**10) send(0, 1, 1);
        send(0, 1, 0);
        send(0, 1, 2);
        send(0, 0, 32'hffff_ffff);

        // Clear after count saturation.
        send(1, 1, 100);
        send(0, 1, 7);

        // Random traffic (use a fixed simulator seed for all three runs).
        repeat (1000) begin
            send($urandom_range(15, 0) == 0,
                 $urandom_range(1, 0), $urandom());
        end

        drain();
        env.scb.report();
`ifdef GUI
        $stop;
`else
        $finish;
`endif
    end

    initial begin
        #50us;
        $fatal(1, "Test timeout");
    end

    initial begin
        wait (env != null);
        wait (env.scb.errors >= 20);
        $fatal(1, "Max errors count!");
    end
endmodule
