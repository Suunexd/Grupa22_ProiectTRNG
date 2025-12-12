module entropy_source (
    input  wire clk,
    input  wire rst,
    output reg  bit_out
);
    reg [15:0] lfsr1;
    reg [15:0] lfsr2;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            lfsr1   <= 16'hACE1;
            lfsr2   <= 16'hBEEF;
            bit_out <= 1'b0;
        end else begin
            // LFSR 1: x^16 + x^14 + x^13 + x^11 + 1
            lfsr1 <= {lfsr1[14:0],
                      lfsr1[15] ^ lfsr1[13] ^ lfsr1[12] ^ lfsr1[10]};

            // LFSR 2: x^16 + x^15 + x^13 + x^4 + 1
            lfsr2 <= {lfsr2[14:0],
                      lfsr2[15] ^ lfsr2[14] ^ lfsr2[12] ^ lfsr2[3]};

            // XOR = amestec de entropie
            bit_out <= lfsr1[0] ^ lfsr2[0];
        end
    end
endmodule
