// Testbench
module test;

  reg [1:0] shiftType;
  reg [31:0] b;
  reg [31:0] a;
  wire[31:0] out;
  
  // Instantiate design under test
  n_bit_shifter shift1(.a(a), .b(b), .shiftType(shiftType),.out(out));
          
  initial begin
    // Dump waves
    $dumpfile("dump.vcd");
    $dumpvars(1);
    
    a = 2'd1;
    b = 2'b01;
    shiftType = 2'b00;
    display;
    
    a = 8'd56;
    b = 2'b01;
    shiftType = 2'b00;
    display;
    
    
    a = 8'd56;
    b = 2'b01;
    shiftType = 2'b01;
    display;
    
    
    a = 8'd56;
    b = 2'b10;
    shiftType = 2'b01;
    display;
    
    a = 8'd127;
    b = 2'b1;
    shiftType = 2'b10;
    display;
    
    a = 8'd128;
    b = 2'b1;
    shiftType = 2'b10;
    display;
    a = 8'd129;
    b = 2'b01;
    shiftType = 2'b11;
    display;
  end
  
  task display;
    #1 $display("a:%0d, b:%0d, Shift Type:%0d, out:%0d",
      a, b,shiftType, out);
  endtask

endmodule