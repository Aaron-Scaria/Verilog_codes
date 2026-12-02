
module seq_1010(input clk, rst, D, output reg Y); // non overlapping

reg[1:0] PS, NS;

parameter S0=2'b00;
parameter S1=2'b01;
parameter S2=2'b10;
parameter S3=2'b11;

always@(posedge clk or posedge rst) begin // seq
	if(rst)
	PS <= S0;
	else
	PS <= NS;
end

always@(*) begin //com
    Y = 0;
    NS = S0;
	case(PS)
	S0: begin Y=0; NS=D?S1:S0; end
	S1: begin Y=0; NS=D?S1:S2; end
	S2: begin Y=0; NS=D?S3:S0; end
	S3: begin
            if (D == 0) begin
                Y = 1;
                NS = S0;
            end
            else begin
                NS = S1;
            end
        end
        default: begin Y=0; NS=S0; end
	endcase
end
endmodule

