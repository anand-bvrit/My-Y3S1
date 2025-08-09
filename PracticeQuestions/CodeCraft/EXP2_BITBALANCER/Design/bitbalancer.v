module bitbalancer #(
    parameter WIDTH = 8
)(
    input  wire [WIDTH-1:0] in,
    output wire             balanced
);

    // Count number of 1's in the input
    integer i;
    reg [$clog2(WIDTH+1)-1:0] ones_count;

    always @(*) begin
        ones_count = 0;
        for (i = 0; i < WIDTH; i = i + 1) begin
            ones_count = ones_count + in[i];
        end
    end

    // Balanced if number of 1's equals number of 0's
    assign balanced = (ones_count == WIDTH/2);

endmodule