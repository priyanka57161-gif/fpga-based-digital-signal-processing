
module signal_generator (
    input wire clk,
    input wire reset,
    input wire enable,
    output reg signed [15:0] sample_out,
    output reg sample_valid
);

    reg [3:0] sample_index;

    always @(posedge clk) begin
        if (reset) begin
            sample_index <= 4'd0;
            sample_out   <= 16'sd0;
            sample_valid <= 1'b0;
        end
        else begin
            sample_valid <= 1'b0;

            if (enable) begin
                case (sample_index)
                    4'd0:  sample_out <=  16'sd0;
                    4'd1:  sample_out <=  16'sd12539;
                    4'd2:  sample_out <=  16'sd23170;
                    4'd3:  sample_out <=  16'sd30273;
                    4'd4:  sample_out <=  16'sd32767;
                    4'd5:  sample_out <=  16'sd30273;
                    4'd6:  sample_out <=  16'sd23170;
                    4'd7:  sample_out <=  16'sd12539;
                    4'd8:  sample_out <=  16'sd0;
                    4'd9:  sample_out <= -16'sd12539;
                    4'd10: sample_out <= -16'sd23170;
                    4'd11: sample_out <= -16'sd30273;
                    4'd12: sample_out <= -16'sd32767;
                    4'd13: sample_out <= -16'sd30273;
                    4'd14: sample_out <= -16'sd23170;
                    4'd15: sample_out <= -16'sd12539;
                endcase

                sample_index <= sample_index + 1'b1;
                sample_valid <= 1'b1;
            end
        end
    end

endmodule
