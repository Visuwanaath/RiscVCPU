module ALU_Top (
    input logic [31:0] a,
    input logic [31:0] b, 
    input logic [3:0] operation,
    input logic clk,
    input logic rst_n,
    input logic enable,
    output logic [31:0] result_out,
    output logic valid_out,
    output logic overflow_out,
    output logic zero_out,
    output logic carry_out
    );
    logic [31:0] result;
    logic overflow;
    logic zero;
    logic carry;
    ALU_Main alu(.a(a),.b(b),.operation(operation),.result(result),.carry(carry),.overflow(overflow));
    assign zero = (result == 32'b0);
    always_ff @ (posedge clk or negedge rst_n)
    begin
        if(~rst_n)
        begin
            result_out <= 32'b0;
            valid_out <= 1'b0;
            overflow_out <= 1'b0;
            carry_out <= 1'b0;
            zero_out <= 1'b0;
        end
        else if(enable)
        begin
            result_out <= result;
            valid_out <= 1'b1;
            carry_out <= carry;
            overflow_out <= overflow;
            zero_out <= zero;
        end
        else
        begin
            valid_out <= 1'b0;
        end
    end

endmodule