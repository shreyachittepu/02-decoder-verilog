//Testbench file of 2-to-4 decoder - decoder2to4_tb.v

`timescale 1ns / 1ps

module decoder_tb;

   
    // Inputs
    reg a, b;

    // Outputs
    wire y3, y2, y1, y0;

    // Instantiate the module under test
    decoder dut(
        .a(a),
        .b(b),
        .y3(y3),
        .y2(y2),
        .y1(y1),
        .y0(y0)
    );
  
  // Initial stimulus
    initial begin
        // Initialize inputs
        a = 0;
        b = 0;

        // Monitor outputs
        $monitor("Time=%0t a=%b b=%b y3=%b y2=%b y1=%b y0=%b",$time, a, b, y3, y2, y1, y0);

        // Apply various input combinations
        #20 a = 0; b = 0; // Test case 1
        #20 a = 0; b = 1; // Test case 2
        #20 a = 1; b = 0; // Test case 3
        #20 a = 1; b = 1; // Test case 4

        // End simulation
        #20 $finish;
    end

endmodule
