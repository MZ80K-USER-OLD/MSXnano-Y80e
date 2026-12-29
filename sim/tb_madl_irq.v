`timescale 1ns/1ps
// Six cases: Z80 and ADL origins, each IM1/IM2/NMI.
// CPU interface only (no MSX wrapper). Verify byte order, 64KiB
// crossing, 24-bit vector, preserved SPS, mode and IEF on return.
module tb_madl_irq;
  reg clkc=0,resetb=0,cpu_ce=0,int_req=0,nmi_req=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce<=!cpu_ce;
  reg [7:0] mem[0:262143];
  wire [23:0] addr;
  wire [7:0] dout,mbase;
  wire [7:0] din=addr<262144?mem[addr]:8'hff;
  wire mem_rd,mem_wr,ftch,iack,adl,madl;
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(1'b0),.dma_req(1'b0),.int_req(int_req),.nmi_req(nmi_req),
    .io_data_in(8'hff),.ivec_data_in(8'hfe),.mem_data_in(din),
    .mem_addr_out(addr),.mem_data_out(dout),.mem_rd(mem_rd),.mem_wr(mem_wr),
    .ftch_tran(ftch),.iack_tran(iack),.adl_mode(adl),.madl_mode(madl),.mbase(mbase));
  integer which,i,j,p,cycles=0,frame_writes=0,frame_reads=0,vec_reads=0,isr_fetch=0;
  reg origin_adl,use_im2,use_nmi,requested=0,ack_seen=0;
  reg [23:0] start_pc,after_pc,vector_pc,frame_base,src,dst;
  reg [7:0] marker,expected;
  localparam [23:0] SP0=24'h030001, VEC=24'h01fffe;
  localparam [15:0] SPS0=16'hf000;
  function [7:0] frame_byte;
    input integer offset;
    begin
      case(offset)
        0:frame_byte=marker;
        1:frame_byte=start_pc[7:0];
        2:frame_byte=start_pc[15:8];
        3:frame_byte=start_pc[23:16];
        default:frame_byte=8'hxx;
      endcase
    end
  endfunction
  initial begin
    if(!$value$plusargs("case=%d",which))$fatal(1,"supply +case=0..5");
    if(which<0 || which>5)$fatal(1,"invalid case");
    origin_adl=(which%2)==1;
    use_im2=(which/2)==1;
    use_nmi=(which/2)==2;
    start_pc=origin_adl?24'h028000:24'h018000;
    after_pc=start_pc+2;
    vector_pc=use_im2?24'h030120:(use_nmi?24'h000066:24'h000038);
    marker={6'b0,!use_im2,origin_adl};
    frame_base=SP0-(origin_adl?4:3);
    src=origin_adl?24'h038000:24'h018100;
    dst=origin_adl?24'h038100:24'h018200;
    for(i=0;i<262144;i=i+1)mem[i]=0;
    // Enter ADL to establish SPL/I/MBASE, then select origin mode.
    mem[0]=8'h31;mem[1]=0;mem[2]=8'hf0;
    mem[3]=8'h5b;mem[4]=8'hc3;mem[5]=0;mem[6]=1;mem[7]=1;
    p='h10100;
    mem[p]=8'h31;p=p+1;mem[p]=1;p=p+1;mem[p]=0;p=p+1;mem[p]=3;p=p+1;
    mem[p]=8'h3e;p=p+1;mem[p]=1;p=p+1;mem[p]=8'hed;p=p+1;mem[p]=8'h6d;p=p+1;
    mem[p]=8'h21;p=p+1;mem[p]=8'hff;p=p+1;mem[p]=1;p=p+1;mem[p]=0;p=p+1;
    mem[p]=8'hed;p=p+1;mem[p]=8'hc7;p=p+1;
    mem[p]=8'hed;p=p+1;mem[p]=use_im2?8'h5e:8'h56;p=p+1;
    mem[p]=8'h21;p=p+1;mem[p]=src[7:0];p=p+1;mem[p]=src[15:8];p=p+1;mem[p]=src[23:16];p=p+1;
    mem[p]=8'h11;p=p+1;mem[p]=dst[7:0];p=p+1;mem[p]=dst[15:8];p=p+1;mem[p]=dst[23:16];p=p+1;
    mem[p]=8'h01;p=p+1;mem[p]=5;p=p+1;mem[p]=0;p=p+1;mem[p]=0;p=p+1;
    mem[p]=8'hed;p=p+1;mem[p]=8'h7d;p=p+1; // STMIX
    mem[p]=8'hfb;p=p+1;
    if(!origin_adl)begin mem[p]=8'h40;p=p+1;end
    mem[p]=8'hc3;p=p+1;mem[p]=start_pc[7:0];p=p+1;mem[p]=start_pc[15:8];p=p+1;
    if(origin_adl)mem[p]=start_pc[23:16];
    mem[start_pc]=8'hed;mem[start_pc+1]=8'hb0;mem[after_pc]=8'h76;
    if(use_im2)begin
      mem[VEC]=vector_pc[7:0];mem[VEC+1]=vector_pc[15:8];mem[VEC+2]=vector_pc[23:16];
    end
    mem[vector_pc]=8'h5b;mem[vector_pc+1]=8'hed;
    mem[vector_pc+2]=use_nmi?8'h45:8'h4d;
    for(i=0;i<5;i=i+1)mem[src+i]=8'h70+i;
    #37 resetb=1;
  end
  always @(negedge clkc)if(resetb)begin
    if(!requested && dut.state_reg==`sDEC2 && dut.page_reg==`ED_PAGE &&
       dut.inst_reg==8'hb0)begin
      requested<=1;
      if(use_nmi)nmi_req<=1;else int_req<=1;
    end
    if(nmi_req && dut.DATAPATH.valid_nmi)nmi_req<=0;
    if(iack)begin int_req<=0;ack_seen<=1;end
  end
  always @(posedge clkc)if(resetb && cpu_ce)begin
    cycles=cycles+1;
    if(cycles>30000)$fatal(1,"timeout pc=%h state=%h",addr,dut.state_reg);
    if(mem_wr)begin
      if(addr>=262144)$fatal(1,"write out of range %h",addr);
      mem[addr]=dout;
      if(addr>=frame_base && addr<SP0)begin
        if(addr!==SP0-1-frame_writes || dout!==frame_byte(addr-frame_base) || adl!==1'b1)
          $fatal(1,"incorrect mixed push addr=%h data=%h count=%d",addr,dout,frame_writes);
        frame_writes=frame_writes+1;
      end
    end
    if(use_im2 && mem_rd && !ftch && addr>=VEC && addr<=VEC+2)begin
      if(frame_writes!=SP0-frame_base || addr!==VEC+vec_reads)
        $fatal(1,"incorrect vector read %h count=%d",addr,vec_reads);
      vec_reads=vec_reads+1;
    end
    if(ftch && mem_rd && addr==vector_pc)begin
      isr_fetch=isr_fetch+1;
      if(dut.DATAPATH.spl_reg!==frame_base || dut.DATAPATH.sp_reg!==SPS0 ||
         frame_writes!=SP0-frame_base || adl!==1'b1 || madl!==1'b1 ||
         mbase!==8'h01 || vec_reads!=(use_im2?3:0))
        $fatal(1,"mixed ISR entry failed SPL=%h writes=%d",dut.DATAPATH.spl_reg,frame_writes);
    end
    if(mem_rd && !ftch && addr>=frame_base && addr<SP0)begin
      if(addr!==frame_base+frame_reads || adl!==1'b1)
        $fatal(1,"incorrect mixed pop %h count=%d",addr,frame_reads);
      frame_reads=frame_reads+1;
    end
    if(ftch && mem_rd && addr==after_pc)begin
      if(!requested || !ack_seen || isr_fetch!=1 || frame_reads!=SP0-frame_base ||
         dut.DATAPATH.spl_reg!==SP0 || dut.DATAPATH.sp_reg!==SPS0 ||
         dut.DATAPATH.bc_long[15:0]!==16'h0000 ||
         adl!==origin_adl || madl!==1'b1 ||
         dut.DATAPATH.ief1_reg!==use_nmi || dut.DATAPATH.ief2_reg!==use_nmi)
        $fatal(1,"mixed return failed SPL=%h mode=%b reads=%d ISR=%d",
          dut.DATAPATH.spl_reg,adl,frame_reads,isr_fetch);
      for(j=0;j<5;j=j+1)if(mem[dst+j]!==mem[src+j])$fatal(1,"LDIR data mismatch");
      $display("PASS MADL IRQ case=%0d origin=%b IM2=%b NMI=%b",which,origin_adl,use_im2,use_nmi);
      $finish;
    end
  end
endmodule
