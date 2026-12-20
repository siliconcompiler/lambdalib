module tb_la_clkdiv2();
   reg clk0, nreset;
   wire clk;
   wire clk90;

   // Clock definitions
   initial clk0 = 0; always #5 clk0 = ~clk0; // 100MHz

   la_clkdiv2 dut (.clkin(clk0), .nreset(nreset), .clk(clk), .clk90(clk90));

   // Crossing check: a register on clk samples a register on clk0 and
   // must get the value from before the shared edge, as in hardware (the
   // divided clock must not lag clk0 by a delta, see la_clkdffrq).
   reg [31:0] xsrc;
   reg [31:0] xdst;
   integer    errors;
   integer    checks;

   initial begin
      xsrc   = 0;
      errors = 0;
      checks = 0;
   end

   always @(posedge clk0)
     xsrc <= xsrc + 1;

   always @(posedge clk) begin
      xdst <= xsrc;
      #1;
      if (nreset) begin
         checks = checks + 1;
         if (xdst !== xsrc - 1) begin
            errors = errors + 1;
            $display("ERROR: clk sampled %0d, expected %0d at %0t",
                     xdst, xsrc - 1, $time);
         end
      end
   end

   // Watchdog Timer: Stop the simulation if it hangs
   initial begin
      #1000;
      $display("Simulation Timeout! Check if clocks are toggling.");
      $finish;
   end

   initial begin
      // Setup VCD dumping
      $dumpfile("waveform.vcd");
      $dumpvars(0, tb_la_clkdiv2);
      // startup
      nreset = 0;
      #107;
      nreset = 1; // release reset
      #300;
      if (errors == 0 && checks > 0)
        $display("Test Finished Successfully (%0d crossing checks)", checks);
      else
        $display("FAILED: %0d of %0d crossing checks", errors, checks);
      $finish;
   end
endmodule
