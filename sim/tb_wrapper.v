`timescale 1ns/1ps
module tb_wrapper;
 reg clk=0, resetb=0;
 always #5 clk=~clk;
 reg [1:0] ce_counter=0;
 always @(posedge clk) ce_counter<=ce_counter+1;
 wire ce=(ce_counter==3);
 wire [15:0] a; wire [23:0] ext_a; wire [22:0] phys;
 wire mreq, rd, wr, m1, ereq, erd, ewr, mapped;
 wire [7:0] dout;
 reg [7:0] mem [0:524287];
 reg [7:0] extmem [0:524287];
 reg [3:0] age=0; wire ready=age>=3;
 wire [7:0] di=mem[a], edi=(ext_a<524288)?extmem[ext_a]:8'hff;
 y80e_msx_wrapper #(.BIOS_CE_DIV(4),.READ_SETUP_CYCLES(5)) dut(
 .RESET_n(resetb),.CLK_n(clk),.clk_enable(ce),.clk_falling(1'b0),
 .WAIT_n(1'b1),.INT_n(1'b1),.NMI_n(1'b1),.BUSRQ_n(1'b1),
 .SDRAM_READ_READY(1'b0),.BIOS_FAST_READ(1'b0),
 .A(a),.MREQ_n(mreq),.RD_n(rd),.WR_n(wr),.M1_n(m1),
 .EXT_A(ext_a),.EXT_PHYSICAL_A(phys),.EXT_MAPPED(mapped),
 .EXT_MREQ_n(ereq),.EXT_RD_n(erd),.EXT_WR_n(ewr),.EXT_READY(ready),.EXT_DI(edi),
 .DI(di),.DO(dout));
 integer i,j,len,calls=0,cycles=0,passes=0,fails=0,ptr;
 integer ext_reads=0,ext_writes=0,ext_ffff=0,fd;
 reg [8*256-1:0] filename,line;
 reg old_rd=1,old_wr=1,old_erd=1,old_ewr=1;
 initial begin
  if(!$value$plusargs("com=%s",filename)) $fatal(1,"Missing +com");
  for(i=0;i<524288;i=i+1) begin mem[i]=0; extmem[i]=0; end
  mem[0]=8'hc3;mem[1]=8'h20;mem[2]=0;mem[5]=8'hc9;
  mem['h20]=8'h31;mem['h21]=0;mem['h22]=8'hf0;
  mem['h23]=8'hcd;mem['h24]=0;mem['h25]=1;mem['h26]=8'h76;
  fd=$fopen(filename,"rb");if(!fd)$fatal(1,"COM open failed");
  len=$fread(mem,fd,256,65536-256);$fclose(fd);
  $display("WRAPPER COM %0s %0d bytes",filename,len);
  #37 resetb=1;
 end
 always @(posedge clk) if(resetb) begin
  cycles=cycles+1;
  if(ereq) age<=0; else if(age<4) age<=age+1;
  if(!ereq) begin
   if(mreq!==1 || a!==0 || phys!==(23'h640000+ext_a[22:0]) || mapped!==1)
     $fatal(1,"Bad MSX/ext split: logical=%h physical=%h A=%h MREQ=%b",ext_a,phys,a,mreq);
   if(ext_a>=524288) $fatal(1,"Outside simulated private banks: %h",ext_a);
   if(!erd && old_erd) ext_reads=ext_reads+1;
   if(!ewr && old_ewr) begin ext_writes=ext_writes+1; extmem[ext_a]=dout; end
   if(((!erd && old_erd)||(!ewr && old_ewr)) && ext_a[15:0]==16'hffff) ext_ffff=ext_ffff+1;
  end
  if(!mreq && !wr && old_wr) mem[a]=dout;
  if(!mreq && !rd && old_rd && !m1 && a==5) begin
   if(dut.core.DATAPATH.bc_reg_out[7:0]!==9) $fatal(1,"Unexpected BDOS call");
   ptr=dut.core.DATAPATH.de_reg_out; line=0;j=0;
   while(mem[ptr]!=36 && j<200) begin line=(line<<8)|mem[ptr];ptr=ptr+1;j=j+1;end
   $display("BDOS %0s",line);
   for(j=dut.core.DATAPATH.de_reg_out;j<ptr-4;j=j+1) begin
    if({mem[j],mem[j+1],mem[j+2],mem[j+3],mem[j+4]}==40'h2050415353) passes=passes+1;
    if({mem[j],mem[j+1],mem[j+2],mem[j+3],mem[j+4]}==40'h204641494c) fails=fails+1;
   end
   calls=calls+1;
  end
  if(!mreq && !rd && old_rd && !m1 && a=='h26) begin
   if(passes!=1 || fails!=0 || calls!=2 || dut.adl_mode!==0)
     $fatal(1,"FAIL passes=%0d fails=%0d calls=%0d mode=%b",passes,fails,calls,dut.adl_mode);
   $display("PASS: Z80 caller; external reads=%0d writes=%0d FFFF accesses=%0d, clocks=%0d",ext_reads,ext_writes,ext_ffff,cycles);
   $finish;
  end
  old_rd<=rd;old_wr<=wr;old_erd<=erd;old_ewr<=ewr;
  if(cycles>1500000) $fatal(1,"Wrapper timeout at %h",dut.ma);
 end
endmodule
