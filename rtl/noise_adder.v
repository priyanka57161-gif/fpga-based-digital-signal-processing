module noise_adder (
    input wire clk,
    input wire reset,
    input wire signed [15:0] signal_in,
    input wire signed [15:0] noise_in,
    input wire sample_valid,
    output reg signed [15:0] noisy_out,
    output reg output_valid
);

    wire signed [16:0] sum;

    assign sum = {signal_in[15], signal_in}
               + {noise_in[15], noise_in};

    always @(posedge clk) begin
        if (reset) begin
            noisy_out <= 16'sd0;
            output_valid <= 1'b0;
        end
        else begin
            output_valid <= 1'b0;

            if (sample_valid) begin
                if (sum > 17'sd32767)
                    noisy_out <= 16'sd32767;
                else if (sum < -17'sd32768)
                    noisy_out <= -16'sd32768;
                else
                    noisy_out <= sum[15:0];

                output_valid <= 1'b1;
            end
        end
    end

endmodule
