ADL test suite / preliminary
ADL01-02: passed on v050e3b2. ADL03: same-value MB write.
ADL04-08: DO NOT RUN on v050e3b2. Future RTL required.
04: long LD (nn),A / LD A,(nn), private RAM execution.
05: 04 plus MB change/restore in private bank 01.
06: 04 plus PC carry across 01FFFF to 020000.
07: 04 plus short LD A,(nn) in ADL, private FFFF isolation.
08: 04 plus long LD HL,nn and LD A,(HL).
Run individually only after corresponding RTL is verified.
Private RAM scratch: 018000+, 01FFFE-020004. Contents overwritten.
Reset before each test. Save work, use expendable SD card or write protection.
No intentional disk writes. Incorrect CPU may hang or corrupt memory.
Future tests are provisional, not emulator/hardware verified.
