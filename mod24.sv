module mod24(
    input clk,
    input prstn,
    input clrn,
    output [4:0] q,
    output [4:0] qbar
);

wire wire_clk, wire_prstn, wire_clrn;

assign wire_clk   = clk;
assign wire_prstn = prstn;
assign wire_clrn = ~( q[4] & q[3] & ~q[2] & ~q[1] & ~q[0] ) & clrn;


// LSB
tff t0(
    .clk(wire_clk),
    .prst(wire_prstn),
    .clr(wire_clrn),
    .t(1'b1),
    .q(q[0]),
    .qbar(qbar[0])
);


// Bit1
tff t1(
    .clk(wire_clk),
    .prst(wire_prstn),
    .clr(wire_clrn),
    .t(q[0]),
    .q(q[1]),
    .qbar(qbar[1])
);


// Bit2
tff t2(
    .clk(wire_clk),
    .prst(wire_prstn),
    .clr(wire_clrn),
    .t(q[1] & q[0]),
    .q(q[2]),
    .qbar(qbar[2])
);


// Bit3
tff t3(
    .clk(wire_clk),
    .prst(wire_prstn),
    .clr(wire_clrn),
    .t(q[2] & q[1] & q[0]),
    .q(q[3]),
    .qbar(qbar[3])
);


// MSB
tff t4(
    .clk(wire_clk),
    .prst(wire_prstn),
    .clr(wire_clrn),
    .t(q[3] & q[2] & q[1] & q[0]),
    .q(q[4]),
    .qbar(qbar[4])
);

endmodule

module tb;
reg clk,prstn,clrn;
wire [4:0] q,qbar;
mod24 uut(.clk(clk),.prstn(prstn),.clrn(clrn),.q(q),.qbar(qbar));
initial begin
	clk=0;
	forever #5 clk=~clk;
	end

initial begin
	prstn=1; clrn=1;
		#10 clrn=0;
	#5 prstn=1; clrn=1;

	#500 $finish;
end
endmodule
