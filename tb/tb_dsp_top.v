`timescale 1ns/1ps

module tb_dsp_top;

    reg clk;
    reg reset;
    reg enable;
    reg signed [15:0] noise_sample;

    wire signed [15:0] noisy_signal;
    wire noisy_valid;
    wire signed [15:0] filtered_signal;
    wire filtered_valid;

    integer sample_count;

    // DUT instantiation
    dsp_top dut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .noise_sample(noise_sample),
        .noisy_signal(noisy_signal),
        .noisy_valid(noisy_valid),
        .filtered_signal(filtered_signal),
        .filtered_valid(filtered_valid)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Main test sequence
    initial begin
        // Generate simulation waveform
        $dumpfile("dsp_waveform.vcd");
        $dumpvars(0, tb_dsp_top);

        reset = 1'b1;
        enable = 1'b0;
        noise_sample = 16'sd1000;
        sample_count = 0;

        // Apply reset
        #20;
        reset = 1'b0;
        enable = 1'b1;

        // Generate input samples
        repeat (30) @(negedge clk);

        enable = 1'b0;

        // Allow pipeline to complete
        repeat (3) @(negedge clk);

        // Verify output samples
        if (sample_count < 16)
            $fatal(1, "FAIL: Insufficient output samples: %0d",
                   sample_count);

        $display("--------------------------------");
        $display("DSP SYSTEM VERIFICATION PASSED");
        $display("Valid output samples: %0d", sample_count);
        $display("Waveform: dsp_waveform.vcd");
        $display("--------------------------------");

        $finish;
    end

    // Output monitoring
    always @(negedge clk) begin
        if (filtered_valid) begin
            sample_count = sample_count + 1;

            if ((^filtered_signal) === 1'bx)
                $fatal(1, "FAIL: Unknown output detected");
        end
    end

    // Simulation timeout
    initial begin
        #1000;
        $fatal(1, "FAIL: Simulation timeout");
    end

endmodule
