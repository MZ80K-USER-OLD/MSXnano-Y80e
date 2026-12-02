v0.3.5 SETUP read guard experiment
Base: verified v0.3.4. Replace only fpga/Y80e/y80e_msx_wrapper.v.
Memory reads (including opcode fetch): SETUP minimum 9 -> 7 clocks at 54 MHz.
Writes, I/O, interrupt acknowledge: unchanged. ACCESS/GAP/core/top/SDRAM/SDC unchanged.
Address mux in v0.3.2 top.v: IDLE accepts update_addr, LATCH count 1,4,5,6,9; FINISH1 at count 9. Nominal worst phase to final latch release <= 10 x 108 MHz periods, excluding propagation and external board timing. New guard 7 x 54 MHz = 129.63 ns, nominal margin 37.04 ns. External latch timing and STA not verified.
Early read skip_first_access_ce retained. Actual speed gain depends on CE and SDRAM slot phase.
No RTL simulator or Gowin build performed. Test boot, DOS, SofaRun, Space Manbow, external slot reads if available, timing and long run. Roll back wrapper to v0.3.4 on failure.
