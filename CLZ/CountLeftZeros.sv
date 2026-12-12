module count_Left_Zeros(
    input logic [31:0] a,
    output logic [4:0] out
    );

    //binary search essentially for a 1. 
    //top 16 bit, then top 8, etc
    logic inTop16;
    logic inTop8;
    logic inTop4;
    logic inTop2;
    logic inTop1;
    logic [4:0] lower8SearchBound;
    logic [4:0] lower4SearchBound;
    logic [4:0] lower2SearchBound;
    logic [4:0] lower1SearchBound;
   
   
    assign inTop16 = |[31:16];
    if(inTop16) assign lower8SearchBound = 4'd16;
    else assign lower8SearchBound = 4'd0;

    assign inTop8 = |[lower8SearchBound + 15:lower8SearchBound];
    if(inTop8) assign lower4SearchBound = 4'd16;
    else assign lower4SearchBound = 4'd0;

endmodule