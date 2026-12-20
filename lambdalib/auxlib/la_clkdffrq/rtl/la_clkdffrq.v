//#############################################################################
//# Function: Positive edge clock generating flop with async reset           #
//# Copyright: Lambda Project Authors. All rights Reserved.                   #
//# License:  MIT (see LICENSE file in Lambda repository)                     #
//#############################################################################
//
// A flop whose output is used as a clock (clock dividers, clock phase
// generators). Use it for every register in a clock path; use la_dffrq for
// data.
//
// Simulation model of the clock output
//
// q is used as a clock. If it were updated with a nonblocking assignment,
// its edge would land after every other register on clk had already
// updated in the same time step, so logic on q would sample their new
// values rather than the old ones a real clock tree delivers: a
// synchronous clk to q crossing would lose and repeat data in RTL
// simulation only. the cell is a plain flop either way, and the same
// description is simulated and built. Lint or CDC rules that flag
// blocking assignments in clocked blocks are waived
// for this cell only.
//
// Rule: never use a nonblocking assignment in a clock path.
//
// Reference: C. Cummings, "Verilog Nonblocking Assignments With Delays,
// Myths & Mysteries", SNUG Boston 2002,
// sunburst-design.com/papers/CummingsSNUG2002Boston_NBAwithDelays.pdf
//
//#############################################################################

module la_clkdffrq #(parameter PROP = "DEFAULT" // cell property
                     )
   (
    input      d,      // data input
    input      clk,    // clock input
    input      nreset, // async active low reset
    output reg q       // clock output
    );

   always @(posedge clk or negedge nreset)
     if (!nreset)
       q = 1'b0;
     else
       q = d;

endmodule
