module clock_gen (
    
    input clk100,
    input sw_mode,
    input btn_step,

    output cpu_clk

);

    parameter DIV_N = 1249999;  // 100MHz / (2 * (DIV_N + 1)) = 40Hz
    parameter DB_TICKS = 1000000;

    // 2 flip flops
    reg s = 0;
    reg mode = 0;

    reg [20:0] counter = 0;
    reg div_clock = 0;
    reg cpu_clk_raw = 0;

    wire btn_clean;

    always @(posedge clk100) begin
    
        // synchronize sw_mode
        s <= sw_mode;
        mode <= s;

        // divider logic
        if(counter == DIV_N) begin
            counter <= 0;
            div_clock <= ~div_clock;
        end
        else begin
            counter <= counter + 1;
        end

        cpu_clk_raw <= mode ? btn_clean : div_clock; 

    end

    // instantiate debounce
    debounce #(.TICKS(DB_TICKS)) u_db (
        .clk100(clk100),
        .btn(btn_step),

        .btn_clean (btn_clean)
    );

    // global clock buffer
    BUFG u_bufg (.I(cpu_clk_raw), .O(cpu_clk));

endmodule