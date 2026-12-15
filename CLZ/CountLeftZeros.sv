module count_Left_Zeros(
    input logic [31:0] a,
    output logic [5:0] out
    );

    //binary search essentially for a 1. 
    //top 16 bit, then top 8, etc
    logic anyOnesExist;
    logic [5:0] mid;
    logic [5:0] high;
    logic [5:0] low;


    assign anyOnesExist = |a[31:0];

    always_comb begin
        low = 6'd0;
        high = 6'd32;
        mid = 6'd0;
        if(~anyOnesExist) out = 6'd32;
        else
        begin
            for(int i = 0; i < 5; i++)
            begin
                mid = (low + high) >> 1;
                if(|(a >> mid)) low = mid;
                else high = mid;
            end
            out = 6'd31 - low;
        end
    end

    

endmodule