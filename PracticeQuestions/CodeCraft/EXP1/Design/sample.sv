// DESIGN & FUNCTION
module PulseTracer(input logic clk, input logic rst, input logic noisy_in, output logic pulse);
  logic prev;
  // RATIONALE FOR I/O NAMES AND PURPOSE
  //RATIONALE FOR WIRES/REG
  //RATIONALE FOR EACH BLOCK

  always_ff @(posedge clk or posedge rst) begin 
    if (rst) begin
      prev <= 0;
      pulse <= 0;
    end else begin
      pulse <= noisy_in & ~prev;
      prev <= noisy_in;
    end
  end
endmodule
