module count_Left_Zeros(
    input logic [31:0] a,
    output logic [4:0] out
    );

    //binary search essentially for a 1. 
    //top 16 bit, then top 8, etc
    logic inTop32;
    logic inTop16;
    logic inTop8;
    logic inTop4;
    logic inTop2;
    logic inTop1;
    logic [4:0] lower8SearchBound;
    logic [4:0] lower4SearchBound;
    logic [4:0] lower2SearchBound;
    logic [4:0] lower1SearchBound;
    
    logic [4:0] mid;
    logic [4:0] high;
    logic [4:0] low;


    assign inTop32 = |a[31:0];
    if(~inTop32) assign out = 4'd32;
    else
    begin
        assign inTop16 = |a[31:16];
        if(inTop16) assign lower8SearchBound = 4'd24;
        else assign lower8SearchBound = 4'd8;

        assign inTop8 = |[lower8SearchBound + 7:lower8SearchBound];
        if(inTop8) assign lower4SearchBound = lower8SearchBound + 4'd4;
        else assign lower4SearchBound = lower8SearchBound - 4'd4;

        
        assign inTop2 = |[lower4SearchBound + 7:lower8SearchBound];
        if(inTop8) assign lower4SearchBound = lower8SearchBound + 4'd4;
        else assign lower4SearchBound = lower8SearchBound - 4'd4;
    
    end
    

    

endmodule