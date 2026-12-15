// Testbench
module test;

  reg [31:0] a;
  wire[31:0] out;
  reg [31:0] expected;
  integer i;
  integer totalPass;
  integer totalFail;

  // Instantiate design under test
  populationCounter shift1(.a(a),.sum(out));
          
  initial begin
    for (i = 0; i < 33; i = i + 1) begin
    a = 32'b11111111111111111111111111111111 >> i;
    expected = 32 - i;
    display;
    end
    for (i = 0; i < 1000; i = i + 1) begin
        a = $random;
        expected = $countones(a);
        display;
    end
    $display("Total Pass: %d", totalPass);
    $display("Total Fail: %d", totalFail);
  end
  
  task display;
    begin
        #1 
        if(out == expected)
        begin
            $display("PASSED: a:%0d, out:%0d", a, out);
            totalPass = totalPass + 1;
        end
        else
            begin
            $display("FAILED: a:%0d, out:%0d", a, out);
            totalFail = totalFail + 1;
            end
    end
  endtask

endmodule