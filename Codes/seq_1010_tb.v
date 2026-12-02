`timescale 1ns/1ns
module seq_1010_tb;
reg clk, rst, D;
wire Y;

seq_1010 seq(.clk(clk),.rst(rst),.D(D),.Y(Y));

initial clk = 0;
always #5 clk=~clk;

initial begin
#5; rst=1'b1;
#10; rst=1'b0;
#10; D=1'b1;
#10; D=1'b0;
#10; D=1'b1;
#10; D=1'b0;

#10; D=1'b0;

#10; D=1'b1;
#10; D=1'b0;
#10; D=1'b1;
#10; D=1'b0;

#20 $finish;
end 
initial $monitor("D=%b | Y=%b", D, Y);
endmodule
