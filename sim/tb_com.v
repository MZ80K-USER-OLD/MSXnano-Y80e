`timescale 1ns/1ps
module tb_com;
 reg clkc=0, resetb=0, cpu_ce=0;
 always #5 clkc=~clkc;
 always @(negedge clkc) cpu_ce <= !cpu_ce;
 wire [23:0] addr;
 wire [7:0] dout;
 wire mem_rd, mem_wr, ftch, t1;
 wire adl_mode, data_long, imm_long;
 wire [7:0] mbase;
 reg [7:0] mem [0:524287];
 wire [7:0] din = addr<524288 ? mem[addr] : 8'hff;
 y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
 .wait_req(1'b0),.dma_req(1'b0),.int_req(1'b0),.nmi_req(1'b0),.io_data_in(8'hff),.ivec_data_in(8'hff),
 .mem_data_in(din),.mem_addr_out(addr),.mem_data_out(dout),.mem_rd(mem_rd),.mem_wr(mem_wr),
 .ftch_tran(ftch),.t1(t1),.adl_mode(adl_mode),.data_long(data_long),.imm_long(imm_long),.mbase(mbase));
 integer i, j, len, calls=0, cycles=0, passes=0, fails=0, ptr;
 reg [8*256-1:0] filename;
 reg [8*256-1:0] line;
 integer fd;
 initial begin
   if (!$value$plusargs("com=%s",filename)) $fatal(1,"Missing +com=...");
   for(i=0;i<524288;i=i+1) mem[i]=0;
   // Bootstrap: LD SP,F000; CALL 0100; HALT. BDOS stub: RET.
   // Jump over address 5 from reset.
   mem[0]=8'hc3; mem[1]=8'h20; mem[2]=0;
   mem[5]=8'hc9;
   mem['h20]=8'h31; mem['h21]=0; mem['h22]=8'hf0;
   mem['h23]=8'hcd; mem['h24]=0; mem['h25]=1; mem['h26]=8'h76;
   fd=$fopen(filename,"rb"); if(!fd) $fatal(1,"COM open failed");
   len=$fread(mem,fd,256,65536-256); $fclose(fd);
   $display("COM %0s %0d bytes",filename,len);
   #37 resetb=1;
 end
 always @(posedge clkc) if (resetb && cpu_ce) begin
   cycles=cycles+1;
   if (mem_wr) begin
     if(addr>=524288) $fatal(1,"Write outside simulated range %h",addr);
     mem[addr]=dout;
   end
   if (ftch && mem_rd && addr==5) begin
     if (dut.DATAPATH.bc_reg_out[7:0]!==9) $fatal(1,"Unexpected BDOS call");
     ptr=dut.DATAPATH.de_reg_out;
     line=0; j=0;
     while(mem[ptr]!=36 && j<200) begin
       line=(line<<8)|mem[ptr]; ptr=ptr+1; j=j+1;
     end
     $display("BDOS %0s",line);
     // Identify PASS / FAIL via space followed by four uppercase ASCII letters.
     for(j=dut.DATAPATH.de_reg_out;j<ptr-4;j=j+1) begin
       if({mem[j],mem[j+1],mem[j+2],mem[j+3],mem[j+4]}==40'h2050415353) passes=passes+1;
       if({mem[j],mem[j+1],mem[j+2],mem[j+3],mem[j+4]}==40'h204641494c) fails=fails+1;
     end
     calls=calls+1;
   end
   if(ftch && mem_rd && addr=='h26) begin
     if(passes!=1 || fails!=0 || calls!=2 || adl_mode!==0) $fatal(1,"FAIL: passes=%0d fails=%0d calls=%0d adl=%b",passes,fails,calls,adl_mode);
     $display("PASS: returned to Z80 caller, CE cycles=%0d",cycles);
     $finish;
   end
   if(cycles>300000) $fatal(1,"Timeout at %h state %h",addr,dut.state_reg);
 end
 // v050e7 simulation-only monitor: MLT must not change the upper byte/flags.
 reg [23:0] mlt_before, mlt_expected;
 reg [7:0] mlt_flags;
 reg [1:0] mlt_pair;
 reg [15:0] mlt_product;
 function [23:0] mlt_reg_value(input [1:0] sel);
   begin
     case(sel)
       2'd0: mlt_reg_value=dut.DATAPATH.bc_long;
       2'd1: mlt_reg_value=dut.DATAPATH.de_long;
       default: mlt_reg_value=dut.DATAPATH.hl_long;
     endcase
   end
 endfunction
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.state_reg==`sIF1B && dut.page_reg==`ED_PAGE &&
       !dut.wait_st && (dut.inst_reg==8'h4c || dut.inst_reg==8'h5c ||
                       dut.inst_reg==8'h6c)) begin
   mlt_pair=dut.inst_reg[5:4];
   mlt_before=mlt_reg_value(mlt_pair);
   mlt_product=mlt_before[15:8]*mlt_before[7:0];
   mlt_expected={mlt_before[23:16],mlt_product};
   mlt_flags=dut.DATAPATH.ff_reg_out;
   #1;
   if(mlt_reg_value(mlt_pair)!==mlt_expected ||
      dut.DATAPATH.ff_reg_out!==mlt_flags)
     $fatal(1,"MLT upper byte/product/flags mismatch");
 end
 // v050e8: verify that a read-modify-write does not change the effective
 // address, including across a signed index displacement bank boundary.
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.DATAPATH.rmw_bank24) begin
   if(dut.DATAPATH.addr_reg_in!==addr)
     $fatal(1,"ADL RMW address changed: read=%h write=%h",addr,dut.DATAPATH.addr_reg_in);
 end
 // Independent full-width signed-index address check at launch.
 reg [23:0] index_base, index_expected;
 reg signed [7:0] index_disp;
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.DATAPATH.indexed24) begin
   index_base=dut.page_reg[0] ? dut.DATAPATH.iy_long : dut.DATAPATH.ix_long;
   index_disp=dut.DATAPATH.addb_in[7:0];
   index_expected=index_base+{{16{index_disp[7]}},index_disp};
   if(dut.DATAPATH.addr_reg_in!==index_expected)
     $fatal(1,"ADL indexed address mismatch");
 end
 // Check both active register bank and the full DE/HL value after EX.
 reg [23:0] ex_de_before, ex_hl_before;
 reg [7:0] ex_flags_before;
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.DATAPATH.upper_ex_dehl) begin
   ex_de_before=dut.DATAPATH.de_long;
   ex_hl_before=dut.DATAPATH.hl_long;
   ex_flags_before=dut.DATAPATH.ff_reg_out;
   #1;
   if(dut.DATAPATH.de_long!==ex_hl_before ||
      dut.DATAPATH.hl_long!==ex_de_before ||
      dut.DATAPATH.ff_reg_out!==ex_flags_before)
     $fatal(1,"24-bit EX DE,HL or flag preservation mismatch");
 end
endmodule
