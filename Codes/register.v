module asyn_reg(
	input wire [7:0] D, rst, 
	input wire clk, en,
	output reg [7:0] Y
);

always @(posedge clk, posedge rst) // but there can be a condition where the enable is only comming without clk, so its wrong
	begin
	if(rst)
	  Y <= 8'b00000000;
	else(en)
	  Y <= D; //logic of D ff when clk is rising
	end
endmodule
