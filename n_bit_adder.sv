module n_bit_adder #(parameter WIDTH = 4)(
    input [WIDTH-1:0] x,
    input [WIDTH-1:0] y, 
    output [WIDTH-1:0] sum,
    output cout,
    output overflow
    );
    wire [WIDTH:0] carry;
    assign carry[0] = 1'b0;
    genvar i;
    for(i = 0; i < WIDTH; i= i + 1)
    begin : adder_Loop
        one_bit_adder add1 (x[i], y[i], carry[i], carry[i+1], sum[i]);
    end
    assign cout = carry[WIDTH];
    assign overflow = cout ^ carry[WIDTH - 1];
endmodule