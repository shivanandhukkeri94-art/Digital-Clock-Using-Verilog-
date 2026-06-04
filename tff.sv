module tff(
	input clk,
	input t,
	input prst,
	input clr,
	output reg q,
	output qbar
);
always@(posedge clk,negedge clr,negedge prst) begin
	case({prst,clr})
		2'b00: begin
			q<=1'bx;
			//qbar<=1'bx;
		end
		2'b01: begin
			q<=1;
			//qbar<=0;
		end
		2'b10: begin
			q<=0;
		end
		2'b11: begin
			if(t) begin
				q<=~q;
			end
			else begin
				q<=q;
			end
		end
	endcase
end
assign qbar=~q;
endmodule

//module tff_tb;
//`timescale 1ns/1ps

module tff_tb;

reg clk;
reg t;
reg prst;
reg clr;

wire q;
wire qbar;

// DUT Instantiation
tff dut(
    .clk(clk),
    .t(t),
    .prst(prst),
    .clr(clr),
    .q(q),
    .qbar(qbar)
);


// Clock Generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


// Test Procedure
initial begin

    // Initial values
    t    = 0;
    prst = 1;
    clr  = 1;

    // Clear operation
    #10;
    clr = 0;

    #10;
    clr = 1;

    // Preset operation
    #10;
    prst = 0;

    #10;
    prst = 1;

    // Hold condition
    #10;
    t = 0;

    #20;

    // Toggle condition
    #10;
    t = 1;

    #60;

    // Hold again
    #10;
    t = 0;

    #20;

    // Invalid condition
    #10;
    prst = 0;
    clr  = 0;

    #10;
    prst = 1;
    clr  = 1;

    #20;

    $finish;

end

endmodule

