// Testbench
module test;

  reg [31:0] a;
  wire[5:0] out;
  // Instantiate design under test
  count_Left_Zeros shift1(.a(a),.out(out));
          
  initial begin
    a = 31'd1;
    expected = 32'd31;
    display;
    
  end
  
  task display;
    #1 $display("a:%0d, out:%0d",
      a, out);
  endtask

endmodule