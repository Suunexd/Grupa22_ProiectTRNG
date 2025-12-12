module byte_buffer (
    input  wire clk,
    input  wire rst,
    input  wire bit_in,
    input  wire bit_valid,
    output reg  [7:0] random_byte,
    output reg  byte_valid
);
    reg [7:0] shift;
    reg [2:0] count;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            shift       <= 8'h00;
            count       <= 3'd0;
            random_byte <= 8'h00;
            byte_valid  <= 1'b0;
        end else begin
            byte_valid <= 1'b0;

            if (bit_valid) begin
                // construim urmatorul shift
                shift <= {shift[6:0], bit_in};

                if (count == 3'd7) begin
                    // byte complet, il “prindem” stabil la output
                    random_byte <= {shift[6:0], bit_in};
                    byte_valid  <= 1'b1;
                    count       <= 3'd0;
                end else begin
                    count <= count + 3'd1;
                end
            end
        end
    end
endmodule
