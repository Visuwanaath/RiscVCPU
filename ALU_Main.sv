module ALU_Main (
    input logic [31:0] a,
    input logic [31:0] b, 
    input logic [3:0] operation,
    output logic [31:0] result,
    output logic carry,
    output logic overflow
    );
    logic [5:0] clzOut;
    logic [31:0] adderSumOut;
    logic adderSub;
    logic adderCout;
    logic adderOverflow;
    logic [31:0] shifterOut;
    logic [1:0] shiftType;
    logic [31:0] popCountSum;

    count_Left_Zeros countLeftZeros(.a(a),.out(clzOut));
    n_bit_adder adder(.x(a),.y(b),.sub(adderSub),.sum(adderSumOut),.cout(adderCout),.overflow(adderOverflow));
    n_bit_shifter shifter (.a(a), .b(b), .shiftType(shiftType),.out(shifterOut));
    populationCounter popCounter (.a(a),.sum(popCountSum));
    
    typedef enum logic [3:0] {
        ADD    = 4'b0000,
        SLL    = 4'b0001,
        SLT    = 4'b0010,
        USLT   = 4'b0011,
        XOR    = 4'b0100,
        SRL    = 4'b0101,
        OR     = 4'b0110,
        AND    = 4'b0111,
        SUB    = 4'b1000,
        CLZ    = 4'b1001,
        POPCNT = 4'b1010,
        SADD   = 4'b1011,
        EQ     = 4'b1100,
        SRA    = 4'b1101,
        ROR    = 4'b1110,
        PASS_B = 4'b1111
    } opCodes;
    
    always_comb begin : ALU_MAIN
        overflow = 1'b0;
        carry = 1'b0;
        result = 32'b0;
        adderSub = 1'b0;
        shiftType = 2'b10;
        case(operation)
            ADD: 
            begin
                adderSub = 1'b0;
                result = adderSumOut;
                carry = adderCout;
                overflow = adderOverflow;
            end
            SLL:
            begin
                shiftType = 2'b00;
                result = shifterOut;
            end
            SLT:
            begin
                adderSub = 1'b1;
                result =  {31'b0,(adderSumOut[31] ^ adderOverflow)};
            end
            USLT:
            begin
                adderSub = 1'b1;
                result = {31'b0,~adderCout};
            end
            XOR:
            begin
                result = a ^ b;
            end
            SRL:
            begin
                shiftType = 2'b01;
                result = shifterOut;
            end
            OR:
            begin
                result = a | b;
            end
            AND:
            begin
                result = a & b;
            end
            SUB:
            begin
                adderSub = 1'b1;
                result = adderSumOut;
                carry = adderCout;
                overflow = adderOverflow;
            end
            CLZ:
            begin
                result = {26'b0,clzOut};
            end
            POPCNT:
            begin
                result = popCountSum;
            end
            SADD:
            begin
                adderSub = 1'b0;
                result = adderSumOut;
                carry = adderCout;
                overflow = adderOverflow;
                if(adderOverflow)
                begin
                    if(a[31] == 1'b0) result = 32'h7fffffff;
                    else result = 32'h80000000;
                end
            end
            EQ:
            begin
                result = {31'b0,a == b};
            end
            SRA:
            begin
                shiftType = 2'b10;
                result = shifterOut;
            end
            ROR:
            begin
                shiftType = 2'b11;
                result = shifterOut;
            end
            PASS_B:
            begin
                result = b;
            end
            default:
                result = 32'b0;
        endcase
    end
endmodule