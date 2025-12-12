module conditioner (
    input  wire clk,
    input  wire rst,
    input  wire bit_in,
    output reg  bit_out,
    output reg  valid
);
    reg [2:0] cnt;
    reg acc;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt   <= 3'd0;
            acc   <= 1'b0;
            bit_out <= 1'b0;
            valid <= 1'b0;
        end else begin
            valid <= 1'b0;
            acc <= acc ^ bit_in;
            cnt <= cnt + 1'b1;

            if (cnt == 3'd7) begin
                bit_out <= acc ^ bit_in;
                valid   <= 1'b1;
                cnt     <= 3'd0;
                acc     <= 1'b0;
            end
        end
    end
endmodule
