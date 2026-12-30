module dsp_top (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire signed [15:0] noise_sample,
    output wire signed [15:0] noisy_signal,
    output wire noisy_valid,
    output wire signed [15:0] filtered_signal,
    output wire filtered_valid
);

    wire signed [15:0] generated_signal;
    wire generated_valid;

    signal_generator u_signal_generator (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .sample_out(generated_signal),
        .sample_valid(generated_valid)
    );

    noise_adder u_noise_adder (
        .clk(clk),
        .reset(reset),
        .signal_in(generated_signal),
        .noise_in(noise_sample),
        .sample_valid(generated_valid),
        .noisy_out(noisy_signal),
        .output_valid(noisy_valid)
    );

    fir_filter u_fir_filter (
        .clk(clk),
        .reset(reset),
        .sample_in(noisy_signal),
        .sample_valid(noisy_valid),
        .sample_out(filtered_signal),
        .output_valid(filtered_valid)
    );

endmodule
