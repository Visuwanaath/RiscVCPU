module count_Left_Zeros(
    input logic [31:0] a,
    output logic [4:0] out
    );

    //binary search essentially for a 1. 
    //top 16 bit, then top 8, etc
    logic anyOnesExist;
    logic [4:0] mid;
    logic [4:0] high;
    logic [4:0] low;

    assign anyOnesExist = |a[31:0];
    if(~anyOnesExist) assign out = 4'd32;
    else
    begin
        low = 4'd0;
        high = 4'd32;
        mid = (high - low);
        mid = mid >> 1;
        
        for(int i = 0; i < 5; i++)
        begin
            if(|a[high:mid]) 
            begin
                low = mid;
            end
            else
            begin
                high = mid;
            end
            mid = (high - low);
            mid = mid >> 1;
        end
    
    end
    

    

endmodule