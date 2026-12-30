`timescale 1ns/1ps

module tb_fir_filter;

    reg clk;
    reg reset;
    reg signed [15:0] sample_in;
    reg sample_valid;

    wire signed [15:0] sample_out;
    wire output_valid;

    fir_filter dut (
        .clk(clk),
        .reset(reset),
        .sample_in(sample_in),
        .sample_valid(sample_valid),
        .sample_out(sample_out),
        .output_valid(output_valid)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    task check_sample;
        input signed [15:0] stimulus;
        input signed [15:0] expected;
        begin
            @(negedge clk);
            sample_in = stimulus;
            sample_valid = 1'b1;

            @(posedge clk);
            #1;

            if (output_valid !== 1'b1)
                $fatal(1, "FAIL: Output valid not asserted");

            if (sample_out !== expected)
                $fatal(1, "FAIL: Expected %0d, received %0d",
                       expected, sample_out);

            $display("PASS: Input=%0d Output=%0d",
                     stimulus, sample_out);

            @(negedge clk);
            sample_valid = 1'b0;
        end
    endtask

    initial begin
        reset = 1'b1;
        sample_in = 0;
        sample_valid = 0;

        repeat (2) @(negedge clk);
        reset = 1'b0;

        // Impulse response: coefficients 1,2,2,2,1 divided by 8
        check_sample(16'sd8000, 16'sd1000);
        check_sample(16'sd0,    16'sd2000);
        check_sample(16'sd0,    16'sd2000);
        check_sample(16'sd0,    16'sd2000);
        check_sample(16'sd0,    16'sd1000);

        $display("--------------------------------");
        $display("FIR IMPULSE RESPONSE TEST PASSED");
        $display("--------------------------------");

        $finish;
    end

    initial begin
        #500;
        $fatal(1, "FAIL: FIR test timeout");
    end

endmodule
