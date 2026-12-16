// Testbench
module test;

  reg [31:0] a;
  reg [31:0] b;
  wire[31:0] out;
  reg [31:0] expected;
  reg sub;
  reg cout;
  reg overflow;
  integer i;
  integer totalPass = 0;
  integer totalFail = 0;
  reg expected_cout;
  reg expected_overflow;
  reg [32:0] tempSum;
  // Instantiate design under test
  n_bit_adder adder(.x(a),.y(b),.sub(sub),.sum(out),.cout(cout),.overflow(overflow));
          
  initial begin
    for (i = 0; i < 33; i = i + 1) begin
        a = 32'b11111111111111111111111111111111 >> i;
        b = 32'b1 << i;
        sub = 0;
        expected = a + b;
        tempSum =  {1'b0, a} + {1'b0, b};
        expected_cout = tempSum[32];
        expected_overflow = (~(a[31] ^ b[31])) & (expected[31] ^ a[31]);
        display;
    end
    for (i = 0; i < 33; i = i + 1) begin
        a = 32'b11111111111111111111111111111111 >> i;
        b = 32'b1 << i;
        sub = 1;
        expected = a - b;
        tempSum =  {1'b0, a} + 1'b1 + {1'b0, ~b};
        expected_cout = tempSum[32];
        expected_overflow = ((a[31] ^ b[31])) & (expected[31] ^ a[31]);
        display;
    end
    for (i = 0; i < 1000; i = i + 1) begin
        a = $random;
        b = $random;
        sub = 0;
        expected = a + b;
        tempSum =  {1'b0, a} + {1'b0, b};
        expected_cout = tempSum[32];
        expected_overflow = (~(a[31] ^ b[31])) & (expected[31] ^ a[31]);
        display;
        a = $random;
        b = $random;
        sub = 1;
        expected = a - b;
        tempSum =  {1'b0, a} + 1'b1 + {1'b0, ~b};
        expected_cout = tempSum[32];
        expected_overflow = ((a[31] ^ b[31])) & (expected[31] ^ a[31]);
        display;
    end
    $display("Total Pass: %d", totalPass);
    $display("Total Fail: %d", totalFail);
  end
  
  task display;
    begin
        #1;
        if (out === expected && cout === expected_cout && overflow === expected_overflow) 
        begin
            $display("PASSED: a:%0d b:%0d sum:%0d cout:%0d overflow:%0d",a, b, out, cout, overflow);
            totalPass = totalPass + 1;
        end
        else begin
            $display("FAILED: a:%0d b:%0d sum:%0d cout:%0d overflow:%0d",a, b, out, cout, overflow);
            totalFail = totalFail + 1;
        end
    end
endtask

endmodule