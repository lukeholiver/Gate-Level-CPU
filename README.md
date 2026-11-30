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
- Constraint: should only switch clock modes while holding reset to prevent short cycles