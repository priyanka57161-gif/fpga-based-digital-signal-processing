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

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        enable = 0;
        noise_sample = 16'sd1000;
        sample_count = 0;

        #20;
        reset = 0;
        enable = 1;

        repeat (30) @(posedge clk);

        enable = 0;

        repeat (3) @(posedge clk);
        @(negedge clk);

        if (sample_count < 16) begin
            $display("FAIL: Insufficient output samples: %0d",
                     sample_count);
            $finish;
        end

        $display("PASS: DSP system produced %0d valid samples",
                 sample_count);
        $display("DSP SYSTEM TEST COMPLETED");
        $finish;
    end

    always @(negedge clk) begin
        if (filtered_valid) begin
            sample_count = sample_count + 1;

            if ((^filtered_signal) === 1'bx) begin
                $display("FAIL: Unknown value detected");
                $finish;
            end
        end
    end

    initial begin
        #1000;
        $display("FAIL: Simulation timeout");
        $finish;
    end

endmodule
