`timescale 1ns/1ps
// Core-level DMA request exercises the same early-exit PC restart path
// as an accepted interrupt, without needing DOS or a 24-bit IRQ handler.
module tb_restart_pc;
  reg clkc=0, resetb=0, cpu_ce=0, dma_req=0, wait_req=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce <= !cpu_ce;
  reg [7:0] mem [0:262143];
  wire [23:0] addr;
  wire [7:0] dout, mbase;
  wire [7:0] din = addr<262144 ? mem[addr] : 8'hff;
  wire mem_rd, mem_wr, ftch, dma_ack, adl_mode;
  y80_top dut(.clkc(clkc), .cpu_ce(cpu_ce), .resetb(resetb), .clearb(resetb),
      .wait_req(wait_req), .dma_req(dma_req), .int_req(1'b0), .nmi_req(1'b0),
      .io_data_in(8'hff), .ivec_data_in(8'hff), .mem_data_in(din),
      .mem_addr_out(addr), .mem_data_out(dout), .mem_rd(mem_rd), .mem_wr(mem_wr),
      .ftch_tran(ftch), .dma_ack(dma_ack), .adl_mode(adl_mode), .mbase(mbase));
  integer case_no, i, j, p, cycles=0, restart_count=0;
  reg [23:0] start_pc, after_pc;
  reg issued=0, dma_seen=0, wait_used=0, wait_seen=0;
  reg pref, long_mode;
  initial begin
    if (!$value$plusargs("case=%d",case_no)) $fatal(1,"Specify +case=0..3");
    if (case_no<0 || case_no>3) $fatal(1,"case out of range");
    long_mode=(case_no>=2);
    pref=(case_no==1 || case_no==3);
    case(case_no)
      0: start_pc=24'h000100;
      1: start_pc=24'h000200;
      2: start_pc=24'h01ffff;
      3: start_pc=24'h01fffe;
    endcase
    after_pc=start_pc+(pref?3:2);
    for(i=0;i<262144;i=i+1) mem[i]=0;
    p=0;
    if(long_mode) begin
      // JP.LIL 010100h (enter ADL).
      mem[0]=8'h5b; mem[1]=8'hc3; mem[2]=0; mem[3]=1; mem[4]=1;
      p='h10100;
    end
    mem[p]=8'h21; p=p+1; mem[p]=0; p=p+1; mem[p]=8'h80; p=p+1;
    if(long_mode) begin mem[p]=0; p=p+1; end
    mem[p]=8'h11; p=p+1; mem[p]=0; p=p+1; mem[p]=8'h81; p=p+1;
    if(long_mode) begin mem[p]=0; p=p+1; end
    mem[p]=8'h01; p=p+1; mem[p]=5; p=p+1; mem[p]=0; p=p+1;
    if(long_mode) begin mem[p]=0; p=p+1; end
    mem[p]=8'hc3; p=p+1; mem[p]=start_pc[7:0]; p=p+1;
    mem[p]=start_pc[15:8]; p=p+1;
    if(long_mode) mem[p]=start_pc[23:16];
    p=start_pc;
    // 49h: long data/short immediate in Z80; 52h: short data/long
    // immediate in ADL. LDIR has no immediate; both must restore prefix.
    if(pref) begin mem[p]=long_mode?8'h52:8'h49; p=p+1; end
    mem[p]=8'hed; mem[p+1]=8'hb0; mem[after_pc]=8'h76;
    for(i=0;i<5;i=i+1) begin
      mem['h8000+i]=8'h30+i; mem['h8100+i]=8'hee;
    end
    #37 resetb=1;
  end
  always @(negedge clkc) if(resetb) begin
    if(!wait_used && ftch && addr==start_pc && dut.state_reg==`sIF1A) begin
      wait_req<=1; wait_used<=1;
    end else if(wait_req && dut.wait_st) begin
      wait_req<=0; wait_seen<=1;
    end
    if(!issued && dut.state_reg==`sDEC2 &&
       dut.page_reg==`ED_PAGE && dut.inst_reg==8'hb0) begin
      dma_req<=1; issued<=1;
    end
    if(dma_ack) begin dma_req<=0; dma_seen<=1; end
  end
  always @(posedge clkc) if(resetb && cpu_ce) begin
    cycles=cycles+1;
    if(mem_wr) begin
      if(addr>=262144) $fatal(1,"out-of-range write %h",addr);
      mem[addr]=dout;
    end
    if(cycles>20000) $fatal(1,"timeout %h state %h",addr,dut.state_reg);
    if(ftch && mem_rd && addr==after_pc) begin
      if(!issued || !dma_seen || !wait_seen || restart_count!=1 ||
         adl_mode!==long_mode || dut.DATAPATH.bc_long[15:0]!==16'h0000)
        $fatal(1,"incomplete restart: DMA=%b WAIT=%b restart=%d BC=%h",
          dma_seen,wait_seen,restart_count,dut.DATAPATH.bc_long);
      for(j=0;j<5;j=j+1)
        if(mem['h8100+j]!==mem['h8000+j]) $fatal(1,"LDIR result at %d",j);
      $display("PASS DMA restart case %0d %h -> %h",case_no,start_pc,after_pc);
      $finish;
    end
    if(dut.DATAPATH.block_pc_rewind) begin
      if(dut.state_reg!==`sPCO || dut.DATAPATH.restart_pc!==start_pc ||
         dut.DATAPATH.addr_reg_in!==start_pc || dut.DATAPATH.tflg_reg!==1'b0 ||
         dut.DATAPATH.ld_pc!==1'b1)
        $fatal(1,"rewind target or write incorrect, saved=%h addr=%h",
            dut.DATAPATH.restart_pc,dut.DATAPATH.addr_reg_in);
      restart_count=restart_count+1;
      #1;
      if(dut.DATAPATH.pc_reg!==start_pc) $fatal(1,"PC not restored");
    end
  end
endmodule
