`timescale 1ns/1ps
module tb_incdec;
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
     if (checks != 480) $fatal(1,"Expected 480 directed INC/DEC checks, got %0d",checks);
   $display("PASS: returned to Z80 caller, CE cycles=%0d, directed register/flag checks=%0d",cycles,checks);
     $finish;
   end
   if(cycles>300000) $fatal(1,"Timeout at %h state %h",addr,dut.state_reg);
 end

 // Independent instruction-level assertions over the full physical register pairs.
 wire [23:0] pairs [0:7];
 assign pairs[0]={dut.DATAPATH.m_bcu_reg,dut.DATAPATH.m_bb_reg,dut.DATAPATH.m_cc_reg};
 assign pairs[1]={dut.DATAPATH.m_deu_reg,dut.DATAPATH.m_dd_reg,dut.DATAPATH.m_ee_reg};
 assign pairs[2]={dut.DATAPATH.m_hlu_reg,dut.DATAPATH.m_hh_reg,dut.DATAPATH.m_ll_reg};
 assign pairs[3]={dut.DATAPATH.a_bcu_reg,dut.DATAPATH.a_bb_reg,dut.DATAPATH.a_cc_reg};
 assign pairs[4]={dut.DATAPATH.a_deu_reg,dut.DATAPATH.a_dd_reg,dut.DATAPATH.a_ee_reg};
 assign pairs[5]={dut.DATAPATH.a_hlu_reg,dut.DATAPATH.a_hh_reg,dut.DATAPATH.a_ll_reg};
 assign pairs[6]=dut.DATAPATH.ix_long;
 assign pairs[7]=dut.DATAPATH.iy_long;
 integer checks=0, target, k;
 reg [23:0] expected [0:7];
 reg [7:0] saved_flags;
 reg [7:0] opcode;
 reg [3:0] page;
 always @(posedge clkc) if (resetb && cpu_ce &&
                             dut.state_reg == `sIF1B && !dut.wait_st) begin
   opcode=dut.DATAPATH.inst_reg;
   page=dut.DATAPATH.page_reg;
   target=-1;
   if (opcode[7:6]==2'b00 && opcode[2:0]==3'b011) begin
     if (page==`MAIN_PG && opcode[5:4]!=2'b11)
       target=(dut.DATAPATH.alt_bnk_reg ? 3 : 0)+opcode[5:4];
     if (page==`DD_PAGE && opcode[5:4]==2'b10) target=6;
     if (page==`FD_PAGE && opcode[5:4]==2'b10) target=7;
   end
   if (target>=0) begin
     for(k=0;k<8;k=k+1) expected[k]=pairs[k];
     saved_flags=dut.DATAPATH.ff_reg_out;
     if (data_long) begin
       if (opcode[3]) expected[target]=expected[target]-24'd1;
       else expected[target]=expected[target]+24'd1;
     end else begin
       if (opcode[3]) expected[target][15:0]=expected[target][15:0]-16'd1;
       else expected[target][15:0]=expected[target][15:0]+16'd1;
     end
     #1;
     for(k=0;k<8;k=k+1)
       if (pairs[k]!==expected[k])
         $fatal(1,"INCDEC pair=%0d target=%0d opcode=%h page=%h actual=%h expected=%h",
                   k,target,opcode,page,pairs[k],expected[k]);
     if(dut.DATAPATH.ff_reg_out!==saved_flags) $fatal(1,"INC/DEC changed flags");
     checks=checks+1;
   end
 end
endmodule
