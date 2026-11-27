`timescale 1ns/1ps

module SimpleCPU_TB;

    // inputs
    reg         clk;
    reg         reset;
    wire [7:0]  DataBusIn;
    
    // outputs
    wire [4:0]  AddressBus;
    wire        write;
    wire        read;
    wire [7:0]  DataBusOut;
    wire        WriteEn;

    // other declares
    reg [7:0] port;
    reg [7:0] mem [0:31];

    // instantiate CPU dut
    SimpleCPU dut (
        .Clock(clk),
        .Reset(reset),
        .DataBusIn(DataBusIn),

        .AddressBus(AddressBus),
        .Write(write),
        .Read(read),
        .DataBusOut(DataBusOut),
        .WriteEn(WriteEn)
    );

    // generate clock
    initial clk = 0;
    always #5 clk = ~clk;   // toggles every 5 ns → 10 ns period
    initial $readmemh("timer_program.hex", mem);

    // stimulus
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, SimpleCPU_TB);
        reset = 1;
        #20 reset = 0;     // wait 20 ns, then release set
        #30000
        wait (port == 8'h07);        // let it count up to 07
        #5 reset = 1;
        $display("--- RESET at t=%0t ---", $time);
        #20 reset = 0;
        #20000
        $finish;             // end the simulation
    end

    // load memory
    assign DataBusIn = mem[AddressBus];

    // strobe
    always @(posedge clk) begin
        if(WriteEn) begin
            if(AddressBus == 5'b11111)
                port <= DataBusOut;
            else
                mem[AddressBus] <= DataBusOut;
        end
    end

    // print
    always @(port) $display("Port changed to %h", port);  // prints every time sig changes

endmodule