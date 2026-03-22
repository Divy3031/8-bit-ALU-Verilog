module ALU(a,b,out,state,Carry,zero);
input [7:0]a,b;
output reg [8:0] out;
output reg Carry,zero;
input [2:0] state;
always @(*)
begin
case(state)
3'b000: out= a + b;//Add
3'b001: out= a - b;// Subtraction
3'b010: out= {1'b0,a & b};//And operation
3'b011: out= {1'b0,a | b};//Or operaton
3'b100: out = {8'b0 , (a>b) ? 1'b1 : 1'b0};//Compartor
3'b101: out= {1'b0,a^b};//Xor operation
3'b110: out = {a,1'b0};//Shift left
3'b111: out= {1'b0,a};//Shift right
default	: out=9'bxxxxxxxxx;
endcase
Carry=out[8];
zero=(out==0);
end
endmodule

