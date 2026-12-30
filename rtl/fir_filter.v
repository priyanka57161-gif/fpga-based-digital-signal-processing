module fir_filter (
    input wire clk,
    input wire reset,
    input wire signed [15:0] sample_in,
    input wire sample_valid,
    output reg signed [15:0] sample_out,
    output reg output_valid
);

    reg signed [15:0] delay1;
    reg signed [15:0] delay2;
    reg signed [15:0] delay3;
    reg signed [15:0] delay4;

    wire signed [18:0] filter_sum;

    assign filter_sum =
        {{3{sample_in[15]}}, sample_in} +
        ({{3{delay1[15]}}, delay1} <<< 1) +
        ({{3{delay2[15]}}, delay2} <<< 1) +
        ({{3{delay3[15]}}, delay3} <<< 1) +
        {{3{delay4[15]}}, delay4};

    always @(posedge clk) begin
        if (reset) begin
            delay1 <= 16'sd0;
            delay2 <= 16'sd0;
            delay3 <= 16'sd0;
            delay4 <= 16'sd0;
            sample_out <= 16'sd0;
            output_valid <= 1'b0;
        end
        else begin
            output_valid <= 1'b0;

            if (sample_valid) begin
                delay4 <= delay3;
                delay3 <= delay2;
                delay2 <= delay1;
                delay1 <= sample_in;

                sample_out <= filter_sum >>> 3;
                output_valid <= 1'b1;
            end
        end
    end

endmodule
