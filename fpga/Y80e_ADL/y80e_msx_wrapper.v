module y80e_msx_wrapper #(parameter Mode=0, IOWait=1, BIOS_CE_DIV=0, READ_SETUP_CYCLES=7)(
 input RESET_n, CLK_n, clk_enable, clk_falling, WAIT_n, INT_n, NMI_n, BUSRQ_n,
 input SDRAM_READ_READY, BIOS_FAST_READ,
 output reg M1_n, MREQ_n, IORQ_n, RD_n, WR_n,
 output RFSH_n, HALT_n, BUSAK_n,
 output reg [15:0] A, output reg update_addr,
 output reg [23:0] EXT_A, output reg [22:0] EXT_PHYSICAL_A,
 output reg EXT_MAPPED, EXT_MREQ_n, EXT_RD_n, EXT_WR_n,
 input EXT_READY, input [7:0] EXT_DI,
 input [7:0] DI, output reg [7:0] DO, output Data_Reverse);
 wire mr,mw,ios,ior,ia,fetch,halt,dma;
 wire [23:0] ma;
 wire adl_mode;
 wire [7:0] mbase;
 wire [15:0] ioa;
 wire [7:0] md,iod;
 reg [7:0] read_data;
 reg [2:0] state;
 wire dec_msx, dec_ext, dec_mapped;
 wire [15:0] dec_msx_a;
 wire [22:0] dec_phys;
 reg pending_ext;
 adl_address_decoder address_decoder (.cpu_addr24(ma), .mbase(mbase),
 .mem_cycle((mr || mw) && !ios && !ia), .msx_select(dec_msx),
 .msx_addr16(dec_msx_a), .ext_select(dec_ext), .ext_mapped(dec_mapped),
 .physical_addr(dec_phys));
 reg pending_io,pending_ack,pending_write,pending_fetch;
 localparam STEP=0, INSPECT=1, SETUP=2, ACCESS=3, GAP=4;
 reg [3:0] setup_age;
 reg [2:0] gap_age;
 reg skip_first_access_ce;
 reg [2:0] bios_ce_count;
 // Count from assertion of read strobes, not from a free-running phase.
 // Only supported divisors 4 and 8 enable the experimental path.
 wire bios_fast_ce = ((BIOS_CE_DIV == 4 && bios_ce_count[1:0] == 2'd3) ||
                      (BIOS_CE_DIV == 8 && bios_ce_count == 3'd7));
 // STEP resumes the core after a serviced request (which may still be high).
 // INSPECT never advances the core; every STEP is followed by a quiet edge.
 wire bus_request = mr || mw || ios || ia;
 wire cpu_ce = RESET_n && (state==STEP);
 assign RFSH_n=1'b1;
 assign HALT_n=~halt;
 assign BUSAK_n=~dma;
 assign Data_Reverse=~WR_n;
 y80_top core(.adl_mode(adl_mode),.mbase(mbase),.cpu_ce(cpu_ce),.clkc(CLK_n),.clearb(RESET_n),.resetb(RESET_n),
 .dma_req(~BUSRQ_n),.int_req(~INT_n),.nmi_req(~NMI_n),.wait_req(1'b0),
 .mem_data_in(read_data),.io_data_in(read_data),.ivec_data_in(8'hff),
 .mem_addr_out(ma),.io_addr_out(ioa),.mem_data_out(md),.io_data_out(iod),
 .mem_rd(mr),.mem_wr(mw),.io_strobe(ios),.io_read(ior),.ivec_rd(ia),
 .ftch_tran(fetch),.halt_tran(halt),.dma_ack(dma));
 always @(posedge CLK_n or negedge RESET_n) begin
  if (!RESET_n) begin
   state<=STEP; bios_ce_count<=0; setup_age<=0; gap_age<=0; skip_first_access_ce<=0; A<=0; DO<=0; read_data<=8'hff; update_addr<=0;
   M1_n<=1; MREQ_n<=1; IORQ_n<=1; RD_n<=1; WR_n<=1;
   pending_ext<=0; EXT_A<=0; EXT_PHYSICAL_A<=0; EXT_MAPPED<=0;
   EXT_MREQ_n<=1; EXT_RD_n<=1; EXT_WR_n<=1;
   pending_io<=0; pending_ack<=0; pending_write<=0; pending_fetch<=0;
  end else case(state)
   STEP: state<=INSPECT;
   INSPECT: if(bus_request) begin
    A<=ios ? ioa : (ia ? ma[15:0] : dec_msx_a); DO<=ios ? iod : md;
    pending_ext<=dec_ext; EXT_A<=dec_ext ? ma : 24'h0;
    EXT_PHYSICAL_A<=dec_phys; EXT_MAPPED<=dec_mapped;
    pending_io<=ios; pending_ack<=ia; pending_write<=mw || (ios && !ior);
    pending_fetch<=fetch; update_addr<=!dec_ext; setup_age<=0; state<=SETUP;
   end else state<=STEP;
   SETUP: begin
    // Allow internal address decoding and synchronous ROM prefetch.
    if (setup_age < 4'd8) setup_age<=setup_age+1'b1;
    // Memory reads: configurable guard (supported trial values 5..7).
    // External address mux is absent in the current board configuration.
    // Keep the original guard and CE for writes, I/O and interrupt ack.
    if((!pending_io && !pending_ack && !pending_write && setup_age >= (READ_SETUP_CYCLES - 1)) ||
       (setup_age>=4'd8 && clk_enable)) begin
    // An early read starts before the original SETUP CE. Do not use
    // that CE to terminate a legacy access; explicit SDRAM ready is OK.
    bios_ce_count<=0;
    skip_first_access_ce<=!clk_enable;
    update_addr<=0; M1_n<=pending_ext || ~(pending_fetch || pending_ack);
    MREQ_n<=pending_ext || pending_io || pending_ack; IORQ_n<=~(pending_io || pending_ack);
    RD_n<=pending_ext || pending_write || pending_ack; WR_n<=pending_ext || ~pending_write;
    EXT_MREQ_n<=!pending_ext; EXT_RD_n<=!pending_ext || pending_write;
    EXT_WR_n<=!pending_ext || !pending_write; state<=ACCESS;
    end
   end
   // Only a positively completed SDRAM read may bypass the legacy CE.
   ACCESS: begin
    bios_ce_count<=bios_ce_count+1'b1;
    if(clk_enable) skip_first_access_ce<=0;
    if(pending_ext ? (!EXT_MAPPED || EXT_READY) : (WAIT_n && ((clk_enable && !skip_first_access_ce) ||
               (!pending_io && !pending_ack && !pending_write && (SDRAM_READ_READY ||
                (BIOS_FAST_READ && bios_fast_ce)))))) begin
    if(!pending_write && !pending_ack) read_data<=pending_ext ? (EXT_MAPPED ? EXT_DI : 8'hff) : DI;
    EXT_MREQ_n<=1; EXT_RD_n<=1; EXT_WR_n<=1;
    M1_n<=1; MREQ_n<=1; IORQ_n<=1; RD_n<=1; WR_n<=1; gap_age<=0; state<=GAP;
    end
   end
   GAP: begin
    // Memory: four full 54 MHz clocks with bus strobes inactive.
    // I/O and interrupt acknowledge retain the legacy enable timing.
    if (pending_io || pending_ack) begin
     if (clk_enable) state<=STEP;
    end else begin
     if (gap_age == 3'd3) state<=STEP;
     else gap_age<=gap_age+1'b1;
    end
   end
   default: state<=STEP;
  endcase
 end
endmodule
