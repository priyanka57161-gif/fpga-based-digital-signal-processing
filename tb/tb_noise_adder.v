`timescale 1ns/1ps

module tb_noise_adder;

    reg clk;
    reg reset;
    reg signed [15:0] signal_in;
    reg signed [15:0] noise_in;
    reg sample_valid;

    wire signed [15:0] noisy_out;
    wire output_valid;

    noise_adder dut (
        .clk(clk),
        .reset(reset),
        .signal_in(signal_in),
        .noise_in(noise_in),
        .sample_valid(sample_valid),
        .noisy_out(noisy_out),
        .output_valid(output_valid)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    task check_result;
        input signed [15:0] signal_value;
        input signed [15:0] noise_value;
        input signed [15:0] expected;
        begin
            @(negedge clk);
            signal_in = signal_value;
            noise_in = noise_value;
            sample_valid = 1'b1;

            @(posedge clk);
            #1;

            if (output_valid !== 1'b1)
                $fatal(1, "FAIL: Output valid not asserted");

            if (noisy_out !== expected)
                $fatal(1, "FAIL: Expected %0d, received %0d",
                       expected, noisy_out);

            $display("PASS: Signal=%0d Noise=%0d Output=%0d",
                     signal_value, noise_value, noisy_out);

            @(negedge clk);
            sample_valid = 1'b0;
        end
    endtask

    initial begin
        reset = 1'b1;
        signal_in = 0;
        noise_in = 0;
        sample_valid = 0;

        repeat (2) @(negedge clk);
        reset = 1'b0;

        // Positive saturation
        check_result(16'sd30000, 16'sd10000, 16'sd32767);

        // Negative saturation
        check_result(-16'sd30000, -16'sd10000, -16'sd32768);

        // Normal signed addition
        check_result(16'sd1200, -16'sd200, 16'sd1000);

        $display("--------------------------------");
        $display("NOISE ADDER TEST PASSED");
        $display("--------------------------------");

        $finish;
    end

    initial begin
        #500;
        $fatal(1, "FAIL: Noise adder test timeout");
    end

endmodule
