module n_bit_adder #(parameter WIDTH = 32)(
    input logic [WIDTH-1:0] x,
    input logic [WIDTH-1:0] y, 
    input logic sub,
    output logic [WIDTH-1:0] sum,
    output logic cout,
    output logic overflow
    );
    wire [WIDTH:0] carry;
    
    assign carry[0] = sub;
    genvar i;
    for(i = 0; i < WIDTH; i= i + 1)
    begin : adder_Loop
        one_bit_adder adder1Bit (x[i], y[i] ^ sub, carry[i], carry[i+1], sum[i]);
    end
    assign cout = carry[WIDTH];
    assign overflow = carry[WIDTH] ^ carry[WIDTH - 1];
endmodule