module memory(
    
    input clk,
    input [4:0] addr,
    input [7:0] din,
    input we,

    output [7:0] dout

);

    // memory and initalization
    reg [7:0] mem [0:31];
    initial $readmemh("timer_program.hex", mem);

    // asynch memory read
    assign dout = mem[addr];

    // synchronous write
    always @(posedge clk) begin
        if(we)
            mem[addr] <= din;
    end
    
endmodule