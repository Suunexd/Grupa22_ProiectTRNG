module apt #(
    parameter int unsigned WINDOW   = 16,
    parameter int unsigned MIN_ONES = 4,
    parameter int unsigned MAX_ONES = 12
)(
    input  wire clk,
    input  wire rst,
    input  wire bit_in,
    output reg  fail
);
    // lățimi calculate din parametri
    localparam int unsigned CountW = (WINDOW <= 1) ? 1 : $clog2(WINDOW + 1);
    localparam int unsigned OnesW  = CountW;

    reg [CountW-1:0] count;
    reg [OnesW-1:0]  ones;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ones  <= '0;
            count <= '0;
            fail  <= 1'b0;
        end else begin
            count <= count + 'd1;
            ones  <= ones + bit_in;

            if (count == WINDOW - 1) begin
                if (ones < MIN_ONES || ones > MAX_ONES)
                    fail <= 1'b1;
                count <= '0;
                ones  <= '0;
            end
        end
    end
endmodule
