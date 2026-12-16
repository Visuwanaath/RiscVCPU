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

  // Instantiate design under test
  n_bit_adder adder(.x(a),.y(b),.sub(sub),.sum(out),.cout(cout),.overflow(overflow));
          
  initial begin
    for (i = 0; i < 33; i = i + 1) begin
        a = 32'b11111111111111111111111111111111 >> i;
        b = 32'b1 << i;
        sub = 0;
        expected = a + b;
        display;
    end
    for (i = 0; i < 33; i = i + 1) begin
        a = 32'b11111111111111111111111111111111 >> i;
        b = 32'b1 << i;
        sub = 1;
        expected = a - b;
        display;
    end
    // for (i = 0; i < 1000; i = i + 1) begin
    //     a = $random;
    //     expected = $countones(a);
    //     display;
    // end
    $display("Total Pass: %d", totalPass);
    $display("Total Fail: %d", totalFail);
  end
  
  task display;
    begin
        #1 
        if(out == expected)
        begin
            $display("PASSED: a:%0d, b:%0d, out:%0d", a,b,  out);
            totalPass = totalPass + 1;
        end
        else
            begin
            $display("FAILED: a:%0d, b:%0d, out:%0d", a,b,  out);
            totalFail = totalFail + 1;
            end
    end
  endtask

endmodule