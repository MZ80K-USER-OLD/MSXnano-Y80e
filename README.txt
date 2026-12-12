v050e3b experimental / v050e3a partial baseline
Only fpga/Y80e_ADL/y80e_core.v changed.
Unconditional JP C3, width prefix capture, third operand via OF2A/B reuse, PC upper byte, ADL transition.
NOT complete eZ80: other long operands, ALU, stack, interrupt, MADL, PC relative wrap and all prefix combinations not verified.
No HDL simulation or Gowin build performed. Do not enable interrupts in ADL tests.
First test legacy MSX, DOS, SofaRun; then isolated DI test only after review.
