`timescale 1ns / 1ps

module tb_mux4to1;

reg  [3:0] i;
reg  [1:0] sel;
wire y;

reg expected;

mux4to1 DUT (
    .i(i),
    .sel(sel),
    .y(y)
);

integer k;

initial begin

    $display("Starting Self-Checking Test...");

    for (k = 0; k < 64; k = k + 1)
    begin
        {i, sel} = k;
        #10;

        expected = i[sel];

        if (y !== expected)
        begin
            $display("TEST FAILED");
            $display("Time = %0t", $time);
            $display("Inputs = %b", i);
            $display("Select = %b", sel);
            $display("Expected = %b, Got = %b",
                     expected, y);
        end
        else
        begin
            $display("PASS : i=%b sel=%b y=%b",
                      i, sel, y);
        end
    end

    $display("Simulation Completed.");
    $finish;

end

endmodule