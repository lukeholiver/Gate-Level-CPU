# Gate-Level-CPU

A simple 8-bit CPU built using logic gates in digital.

When converting to verilog, ran into multiple driver issue with datapath.dig: tri-state driver connecting to databus creates multiple drivers. 
Fix: multiplexer for internal signals

differences between verilog and Digital:
- changed DFF from logic gates to actual modules so they start at 0
- changed DataBus to remove multiple drivers issue, split in/out, added mux
- split databus into databusin and databusout
- added dedicated WriteEn port (simple CPU)
- added dedicated reset port (instructionsequencerFSM)
- added dedicated read port (datapath)


adding clock modes for step and autoclock
- Constraint: should only switch clock modes while holding reset to prevent short cycles -> actually not an issue lol
- 

icarus commands:

```
iverilog -o sim tb/SimpleCPU_TB.v SimpleCPU.v && vvp sim
iverilog -o sim_cg tb/clock_gen_TB.v clock_gen.v debounce.v tb/BUFG.v && vvp sim_cg
```


README Structure

1. Title and Summary
2. Overview - built gate level ISA for class project; ported to hardware
3. Architecture - SimpleCPU 
4. ISA - table with 8 instructions and opcodes
5. memory map + output port
6. Demo program
7. Digital to Verilog
    - tri state buses
    - gate built flip flops are chud -> replace with DFF module
    - real reset port
    - write & ~clk
8. FPGA implementation
    - top level block list
    - controls table (reset, step, mode switch)
    - operating notes
9. Verification
10. Repo structure
11. future work