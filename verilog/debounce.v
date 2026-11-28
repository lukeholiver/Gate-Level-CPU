module debounce (
    
    input clk100,
    input btn,
    output reg btn_clean = 0

);

    parameter TICKS = 1000000;
    reg [19:0] counter = 0;

    // 2 flip flops
    reg s1 = 0;
    reg s2 = 0;
    
    always @(posedge clk100) begin

        // synchronize btn
        s1 <= btn;
        s2 <= s1;

        // compare btn and synch input
        if(btn_clean == s2) begin
            counter <= 0;   
        end

        else begin
            if(counter == TICKS) begin
                btn_clean <= s2;
                counter <= 0;
            end
            else
                counter <= counter + 1;
        end

    end

endmodule