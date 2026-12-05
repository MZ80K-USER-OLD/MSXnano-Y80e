v0.4.3 direct internal address trial
Base: v0.4.1 DIV=4. Replace two RTL files.
Remove unused external address mux (ports already commented in supplied top.v). Keep update_addr interface for compatibility. Replace WAIT FSM reset reference IDLE with WAIT_IDLE (both zero).
READ_SETUP_CYCLES=5 default trial; 7 restores original read timing, 6 intermediate. Keep BIOS_CE_DIV=4. Writes, IO, GAP, ACCESS, CPU CE and SDC unchanged. No new physical external bus pins. Do not use with external multiplexed bus hardware.
No synthesis or hardware test performed. Check boot, DOS, SofaRun, Space Manbow, BASIC and timing. If failure restore 7 or revert patch.
