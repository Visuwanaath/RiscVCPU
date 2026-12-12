module n_bit_shifter #(parameter WIDTH = 4)(
    input [WIDTH - 1:0] a,
    input [WIDTH - 1 :0] b, 
    input [1:0] shiftType,
    output [WIDTH -1:0] out
    );
    //different Shift Types are [Logical Left 2'b00, Logical Right 2'b01, Arithmetic right 2'b10, Rotate right 2'b11]
    reg [WIDTH -1: 0] placeholder1, placeholder2;
    case(shiftType)
        2'b00: out = a << b[4:0];
        2'b01: out = a >> b[4:0];
        2'b10: out = a >>> b[4:0];
        2'b11: 
        begin
            placeholder1 = a;
            placeholder2 = a;
            placeholder1 = placeholder1 << b[4:0];
            placeholder2 = placeholder2 >> (WIDTH - b[4:0]);
            out = placeholder1 | placeholder2;
        end
        default: out = a;

    endcase
endmodule