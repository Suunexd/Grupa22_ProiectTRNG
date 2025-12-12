module rct #(
    parameter int unsigned MAX_RUN = 8
)(
    input  wire clk,
    input  wire rst,
    input  wire bit_in,
    output reg  fail
);
    reg last;
    reg [$clog2(MAX_RUN+2)-1:0] count;  // contor dimensionat automat

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            last  <= 1'b0;
            count <= '0;
            fail  <= 1'b0;
        end else begin
            if (bit_in == last)
                count <= count + 1'b1;
            else
                count <= {{($bits(count)-1){1'b0}},1'b1}; // 1, pe lățimea lui count

            last <= bit_in;

            if (count > MAX_RUN)
                fail <= 1'b1;
        end
    end
endmodule
