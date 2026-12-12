module n_bit_shifter #(parameter WIDTH = 32)(
    input logic [WIDTH - 1:0] a,
    input logic [WIDTH - 1:0] b, 
    input logic [1:0] shiftType,
    output logic [WIDTH -1:0] out
    );
    //different Shift Types are [Logical Left 2'b00, Logical Right 2'b01, Arithmetic right 2'b10, Rotate right 2'b11]
    always_comb begin
    
    case(shiftType)
        2'b00: out = a << b[4:0];
        2'b01: out = a >> b[4:0];
        2'b10: out = a >>> b[4:0];
        2'b11: 
        begin
            //placeholder created latches
            out = a >> b[4:0] | a << (WIDTH - b[4:0]);
        end
        default: out = a;

    endcase
        
    end
endmodule