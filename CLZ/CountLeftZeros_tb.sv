// Testbench
module test;

  reg [31:0] a;
  wire[5:0] out;
  reg [5:0] expected;
  integer i;
  integer totalPass;
  // Instantiate design under test
  count_Left_Zeros shift1(.a(a),.out(out));
          
  initial begin
    for (i = 0; i < 33; i = i + 1) begin
    a = 32'b11111111111111111111111111111111 >> i;
    expected = i;
    display;
    end
    $display("Total Passed %0d/33", totalPass);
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
            end
    end
  endtask

endmodule