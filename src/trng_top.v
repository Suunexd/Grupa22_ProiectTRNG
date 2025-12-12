module trng_top (
    input  wire clk,
    input  wire rst,
    output wire rand_bit,
    output wire valid,
    output wire [7:0] random_byte,
    output wire byte_valid,
    output wire error
);
    wire raw_bit;
    wire rct_fail, apt_fail;

    entropy_source es (
        .clk(clk),
        .rst(rst),
        .bit_out(raw_bit)
    );

    rct rct_i (
        .clk(clk),
        .rst(rst),
        .bit_in(raw_bit),
        .fail(rct_fail)
    );

    apt apt_i (
        .clk(clk),
        .rst(rst),
        .bit_in(raw_bit),
        .fail(apt_fail)
    );

    conditioner cond (
        .clk(clk),
        .rst(rst),
        .bit_in(raw_bit),
        .bit_out(rand_bit),
        .valid(valid)
    );

    byte_buffer bb (
        .clk(clk),
        .rst(rst),
        .bit_in(rand_bit),
        .bit_valid(valid),
        .random_byte(random_byte),
        .byte_valid(byte_valid)
    );

    assign error = rct_fail | apt_fail;
endmodule
