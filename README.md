# Gate-Level-CPU
A simple 8-bit CPU built using logic gates in digital.

When converting to verilog, ran into multiple driver issue with datapath.dig: tri-state driver connecting to databus creates multiple drivers. 
Fix: multiplexer for internal signals
