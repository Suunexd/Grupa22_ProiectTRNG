module trng_tb;
  reg clk = 0;
  reg rst = 1;

  wire rand_bit;
  wire valid;
  wire [7:0] random_byte;
  wire byte_valid;
  wire error;

  trng_top dut (
    .clk(clk),
    .rst(rst),
    .rand_bit(rand_bit),
    .valid(valid),
    .random_byte(random_byte),
    .byte_valid(byte_valid),
    .error(error)
  );

  always #5 clk = ~clk;

  integer f;
  reg file_open;

  initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, trng_tb);

    f = $fopen("random.bin", "wb");
    if (f == 0) $fatal(1, "Could not open random.bin");

    file_open = 1'b1;

    #20 rst = 0;

    #200000 begin
      file_open = 1'b0;
      $fclose(f);
      $finish;
    end
  end

  always @(posedge clk) begin
    if (file_open && !rst && byte_valid) begin
      $fwrite(f, "%c", random_byte);
    end
  end
endmodule
