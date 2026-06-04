module mod60(
    input clk,
    input prstn,
    input clrn,
    output [5:0] q,
    output [5:0] qbar
);

wire wire_clk, wire_prstn;
wire wire_clrn;


// MOD-60 detection logic
// Detect 60 = 111100

assign wire_clrn = ~( q[5] & q[4] & q[3] & q[2] & ~q[1] & ~q[0] ) & clrn;

assign wire_clk   = clk;
assign wire_prstn = prstn;


// Bit0 (LSB)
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


// Bit4
tff t4(
    .clk(wire_clk),
    .prst(wire_prstn),
    .clr(wire_clrn),
    .t(q[3] & q[2] & q[1] & q[0]),
    .q(q[4]),
    .qbar(qbar[4])
);


// Bit5 (MSB)
tff t5(
    .clk(wire_clk),
    .prst(wire_prstn),
    .clr(wire_clrn),
    .t(q[4] & q[3] & q[2] & q[1] & q[0]),
    .q(q[5]),
    .qbar(qbar[5])
);

endmodule


//`timescale 1ns/1ps

module mod60_tb;

reg clk;
reg prstn;
reg clrn;

wire [5:0] q;
wire [5:0] qbar;


// DUT Instantiation
mod60 dut(
    .clk(clk),
    .prstn(prstn),
    .clrn(clrn),
    .q(q),
    .qbar(qbar)
);


// Clock Generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


// Stimulus
initial begin

    // Initialize
    prstn = 1;
    clrn  = 0;

    // Apply clear
    #10;
    clrn = 1;

    // Run counter
    #700;

    // Apply preset
    #10;
    prstn = 0;

    #10;
    prstn = 1;

    // Run again
    #100;

    $finish;

end

endmodule
