`timescale 1ns/1ps

module debounce_TB;

    // inputs
    reg         clk100;
    reg        btn;
        
    // outputs
    wire        out;
    
    
    // instantiate debounce dut
    debounce #(.TICKS(5)) dut (
        .clk100(clk100),
        .btn(btn),
        .btn_clean(out)
    );

    // generate clock
    initial clk100 = 0;
    always #5 clk100 = ~clk100;   // toggles every 5 ns → 10 ns period

    // stimulus
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, debounce_TB);

        btn = 0;

        // bounce on press
        repeat (6) #7 btn = ~btn;
        btn = 1;

        // hold high

        btn = 1; 
        #200;

        // bounce on release
        repeat (6) #7 btn = ~btn;
        btn = 0;
        
        // hold low
        btn = 0; 
        #200; 

        $finish;             // end the simulation
    end

    // print
    always @(out) $display("t=%0t btn_clean=%b", $time, out);  // prints every time btn_out goes high

endmodule