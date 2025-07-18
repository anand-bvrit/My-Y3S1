`timescale 1ns/1ps

module tb_PulseTracer;

  logic clk;
  logic rst;
  logic noisy_in;
  logic pulse;

  // Instantiate DUT
  PulseTracer dut (
    .clk(clk),
    .rst(rst),
    .noisy_in(noisy_in),
    .pulse(pulse)
  );

  // Clock generation (10ns period)
  always #5 clk = ~clk;

  // VCD Dump for waveform viewing
  initial begin
    $dumpfile("pulse_tracer.vcd");
    $dumpvars(0, tb_PulseTracer);
  end

  // Task to inject noisy signal and check pulse
  task automatic inject_noise(input [31:0] pattern, input integer cycles);
    begin
      integer i;
      for (i = 0; i < cycles; i++) begin
        noisy_in = pattern[i];
        @(posedge clk);
        $display("[%0t ns] noisy_in = %b, pulse = %b", $time, noisy_in, pulse);
      end
    end
  endtask

  initial begin
    // Init
    clk = 0;
    noisy_in = 0;
    rst = 1;
    @(posedge clk);
    rst = 0;

    $display("\n--- TEST 1: Clean Rising Edge ---");
    inject_noise(32'b00000000000000000000000000000001, 8);  // Single rising edge

    $display("\n--- TEST 2: Noisy Glitch (0-1-0-1) ---");
    inject_noise(32'b00000000000000000000000000001010, 8);  // Glitches: expect only first rising edge detected

    $display("\n--- TEST 3: Held High for Multiple Cycles ---");
    inject_noise(32'b00000000000000000000000011110000, 8);  // Held high: pulse must be only 1 clock cycle

    $display("\n--- TEST 4: Rapid Pulses (simulate switch bounce) ---");
    inject_noise(32'b01010101010101010101010101010101, 32); // Many rising edges — every alternate should pulse

    $display("\n--- TEST 5: Multiple rising edges with gaps ---");
    inject_noise(32'b00010001000100010001000100010001, 32); // Sparse rising edges — each separated

    $display("\n--- TEST 6: Random Pattern ---");
    inject_noise(32'b11010011101010110010100011010101, 32);

    $display("Test completed.");
    $finish;
  end

endmodule
