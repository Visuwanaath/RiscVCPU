module one_bit_adder ( 
    input logic a, b, cin,
    output logic cout, sum );
    assign sum = cin ? ~(a ^ b) : (a ^ b);
    assign cout = (cin & (a ^ b)) | (a & b);
endmodule