`timescale 1ns/1ps

module clock_gen_TB;

    // inputs
    reg         clk100;
    reg         sw_mode;
    reg         btn_step;
        
    // outputs
    wire        clk_out;
    
    // instantiate clock_gen dut
    clock_gen #(.DIV_N(3), .DB_TICKS(5)) dut (
        .clk100(clk100),
        .sw_mode(sw_mode),
        .btn_step(btn_step),

        .cpu_clk(clk_out)
    );

    // generate clock
    initial clk100 = 0;
    always #5 clk100 = ~clk100;   // toggles every 5 ns → 10 ns period

    // stimulus
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, clock_gen_TB);

        // auto mode
        sw_mode = 0;
        btn_step = 0;
        #400

        // manual mode
        sw_mode = 1;
        #100

        // one step with bounce
        repeat (7) #7 btn_step = ~btn_step;
        #200;
        repeat (7) #7 btn_step = ~btn_step;
        #200

        $finish;             // end the simulation
    end

    // print
    always @(clk_out) $display("t=%0t clk_out = %b", $time, clk_out);  // prints every time btn_out goes high

endmodule