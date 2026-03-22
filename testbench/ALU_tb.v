module TB();
reg [7:0]A,B;
wire [8:0] OUT;
wire CARRY,ZERO;
reg [2:0] SAT;
 ALU dut(.a(A),.b(B),.state(SAT),.out(OUT),.Carry(CARRY),.zero(ZERO));
initial
begin
A=0;B=0;SAT=0;
#50 SAT=3'b000;A=255;B=255;
#50 SAT=3'b001;A=5;B=5;
#50 SAT=3'b010;A=128;B=255;
#50 SAT=3'b011;A=64;B=4;
#50 SAT=3'b100;A=3;B=1;
#50 SAT=3'b101;A=10;B=20;
#50 SAT=3'b110;A=3;B=1;
#50 SAT=3'b111;A=128;B=0;
$monitor("time=%0t state=%b A=%d B=%d OUT=%d Carry=%b Zero=%b",
         $time, SAT, A, B, OUT, CARRY, ZERO);
#100 $finish;
end
endmodule
