
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.12.2026 11:25:24
// Design Name: 
// Module Name: digital_controller_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module digital_controller_tb;

reg reset;
reg enable;
reg a;
reg b;

wire y;

integer i;

// Design Under Test
digital_controller uut (
    .reset(reset),
    .enable(enable),
    .a(a),
    .b(b),
    .y(y)
);

initial begin

    $display("--------------------------------------");
    $display(" DIGITAL CONTROLLER TESTBENCH");
    $display("--------------------------------------");

    // TEST 1: All 16 Truth Table Combinations

    $display("\nTESTING ALL 16 COMBINATIONS");

    for (i = 0; i < 16; i = i + 1)
    begin
        {reset, enable, a, b} = i;
        #10;

        $display("Reset=%b Enable=%b A=%b B=%b | Y=%b",
                  reset, enable, a, b, y);
    end

    // VALIDATION 1: Normal Case

    $display("\nVALIDATION 1: NORMAL CASE");

    reset = 0;
    enable = 1;
    a = 1;
    b = 1;
    #10;

    $display("Expected = 1, Observed = %b", y);

    if (y === 1'b1)
        $display("RESULT: PASS");
    else
        $display("RESULT: FAIL");


    // VALIDATION 2: Missing Input Case

    $display("\nVALIDATION 2: MISSING INPUT CASE");

    reset = 0;
    enable = 1;
    a = 1'bz;
    b = 1;
    #10;

    $display("Expected = X, Observed = %b", y);

    if (y === 1'bx)
        $display("RESULT: PASS");
    else
        $display("RESULT: FAIL");


    // VALIDATION 3: Constraint Violation

    $display("\nVALIDATION 3: CONSTRAINT VIOLATION");

    reset = 1'bx;
    enable = 1;
    a = 1;
    b = 1;
    #10;

    $display("Expected = X, Observed = %b", y);

    if (y === 1'bx)
        $display("RESULT: PASS");
    else
        $display("RESULT: FAIL");


    $display("\n--------------------------------------");
    $display(" SIMULATION COMPLETED");
    $display("--------------------------------------");

    $finish;

end

endmodule