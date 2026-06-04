module digital_clock(
	input clk,
	input prstn,clrn,
	output [5:0]sec,
	output [5:0]min,
	output [4:0]hrs
	);

wire w_clk,w_prstn,w_clrn;
assign w_clk=clk;
assign w_prstn=prstn;
assign w_clrn=clrn;

assign w_and = sec[5] & sec[4] & sec[3] & sec[2] & ~sec[1] & ~sec[0];
assign w_and1= min[5] & min[4] & min[3] & min[2] & ~min[1] & ~min[0];
mod60 scd(.clk(w_clk),
	.prstn(w_prstn),
	.clrn(w_clrn),
	.q(sec)
	);

mod60 mins(.clk(w_and),
	.prstn(w_prstn),
	.clrn(w_clrn),
	.q(min)
	);

mod24 hr(.clk(w_and1),
	.prstn(w_prstn),
	.clrn(w_clrn),
	.q(hrs)
	);

endmodule



//`timescale 1ns/1ps

module tb_digital_clock;

reg clk;
reg prstn;
reg clrn;

wire [5:0] sec;
wire [5:0] min;
wire [4:0] hrs;

digital_clock dut (
    .clk(clk),
    .prstn(prstn),
    .clrn(clrn),
    .sec(sec),
    .min(min),
    .hrs(hrs)
);


// Clock Generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;   // 10ns period
end


// Stimulus
initial begin

    prstn = 1;
    clrn  = 0;

    #20;
    clrn = 1;       // release preset

    // Run simulation
    #50000;

    $finish;
end


// Monitor
/*initial begin
    $monitor("Time=%0t  Hours=%0d  Minutes=%0d  Seconds=%0d",
              $time, hrs, min, sec);
end*/

endmodule
