module top (

    input clk100,
    input btn_reset,

    // for clock mode and step
    input sw_mode,
    input btn_step,

    // for 7 seg display
    output [6:0] seg,
    output [3:0] an

);
    
    // cpu wires
    wire cpu_clk;
    wire [7:0] DataBusIn;
    wire [4:0] AddressBus;
    wire [7:0] DataBusOut;
    wire WriteEn;

    // reset synchronizer
    reg s = 1;
    reg cpu_rst = 1;

    always @(posedge cpu_clk) begin
        s <= btn_reset;
        cpu_rst <= s;
    end

    // port register
    wire mem_we;
    wire port_we;

    assign mem_we  = WriteEn && (AddressBus != 5'd31);
    assign port_we = WriteEn && (AddressBus == 5'd31);

    reg [7:0] port = 0;
    always @(posedge cpu_clk) begin
        if(cpu_rst)
            port <= 0;
        else if(port_we)
            port <= DataBusOut;
    end

    // 7 segment display
    display_mux u_display (
        .clk(clk100),
        .reset(1'b0),
        .value(port),

        .seg(seg),
        .an(an)
    );

    
    // instantiate CPU
    SimpleCPU CPU (
        .Clock(cpu_clk),
        .Reset(cpu_rst),
        .DataBusIn(DataBusIn),

        .AddressBus(AddressBus),
        .Write(), // artifact from digital cpu
        .Read(), // artifact from digital cpu
        .DataBusOut(DataBusOut),
        .WriteEn(WriteEn)
    );

    // instantiate memory
    memory u_mem (
        .clk(cpu_clk),
        .addr(AddressBus),
        .din(DataBusOut),
        .we(mem_we),

        .dout(DataBusIn)
    );

    // instantiate clock gen
    clock_gen u_clk_gen (
        .clk100(clk100),
        .sw_mode(sw_mode),
        .btn_step(btn_step),

        .cpu_clk(cpu_clk)
    );

endmodule