`timescale 1ns/1ps
// CPU bus-level IM0 test, all 256 vectors x ADL/MADL origins.
// Acknowledge substitutes ONLY the opcode; CALL operands use memory
// at the interrupted PC (2 or 3 bytes). No MSX wrapper here.
module tb_im0;
  reg clkc=0,resetb=0,cpu_ce=0,int_req=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce<=!cpu_ce;
  reg [7:0] mem[0:262143];
  reg [7:0] irq_opcode;
  wire [23:0] addr;
  wire [7:0] dout,mbase;
  wire [7:0] din=addr<262144?mem[addr]:8'hff;
  wire mem_rd,mem_wr,ftch,iack,halt,adl,madl;
  integer hold_left=3;
  wire wait_req=(dut.state_reg==`sINTA && hold_left>0);
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(wait_req),.dma_req(1'b0),.int_req(int_req),.nmi_req(1'b0),
    .io_data_in(8'hff),.ivec_data_in(irq_opcode),.mem_data_in(din),
    .mem_addr_out(addr),.mem_data_out(dout),.mem_rd(mem_rd),.mem_wr(mem_wr),
    .ftch_tran(ftch),.iack_tran(iack),.halt_tran(halt),
    .adl_mode(adl),.madl_mode(madl),.mbase(mbase));
  integer which,opcode,i,p,cycles=0,writes=0,reads=0,isr_seen=0,acks=0;
  reg origin_adl,use_madl,long_entry,valid_rst,valid_call,valid;
  reg requested=0,ack_seen=0,ack_prev=0;
  reg [23:0] start_pc,base_pc,ret_pc,target,top_sp,frame;
  reg [7:0] marker;
  integer frame_len,immbytes;
  localparam [23:0] SPL0=24'h030001;
  localparam [15:0] SPS0=16'hf000;
  function [7:0] frame_byte;
    input integer offset;
    integer idx;
    begin
      if(use_madl && offset==0)frame_byte=marker;
      else begin
        idx=offset-(use_madl?1:0);
        case(idx)
          0:frame_byte=ret_pc[7:0];
          1:frame_byte=ret_pc[15:8];
          2:frame_byte=ret_pc[23:16];
          default:frame_byte=8'hxx;
        endcase
      end
    end
  endfunction
  initial begin
    if(!$value$plusargs("case=%d",which))$fatal(1,"+case=0..3 required");
    if(!$value$plusargs("opcode=%h",opcode))$fatal(1,"+opcode=00..ff required");
    if(which<0 || which>3 || opcode<0 || opcode>255)$fatal(1,"invalid case");
    irq_opcode=opcode[7:0];
    origin_adl=which[0];use_madl=which[1];
    long_entry=origin_adl||use_madl;
    valid_rst=(irq_opcode&8'hc7)==8'hc7;
    valid_call=irq_opcode==8'hcd;
    valid=valid_rst||valid_call;
    start_pc=origin_adl?24'h028000:24'h018000;
    base_pc=start_pc+1; // HALT's return PC
    immbytes=valid_call?(long_entry?3:2):0;
    ret_pc=base_pc+immbytes;
    target=valid_call?(long_entry?24'h028f20:24'h018f20):
           (long_entry?24'h000000:24'h010000)|{16'b0,2'b00,irq_opcode[5:3],3'b000};
    top_sp=long_entry?SPL0:{8'h01,SPS0};
    frame_len=valid?(origin_adl?3:2)+(use_madl?1:0):0;
    frame=top_sp-frame_len;
    marker={6'b0,1'b1,origin_adl};
    for(i=0;i<262144;i=i+1)mem[i]=0;
    // Z80 stack, then JP.LIL to native setup.
    mem[0]=8'h31;mem[1]=0;mem[2]=8'hf0;
    mem[3]=8'h5b;mem[4]=8'hc3;mem[5]=0;mem[6]=1;mem[7]=1;
    p='h10100;
    mem[p]=8'h31;p=p+1;mem[p]=1;p=p+1;mem[p]=0;p=p+1;mem[p]=3;p=p+1;
    mem[p]=8'h3e;p=p+1;mem[p]=1;p=p+1;mem[p]=8'hed;p=p+1;mem[p]=8'h6d;p=p+1;
    mem[p]=8'hed;p=p+1;mem[p]=8'h46;p=p+1; // IM0
    mem[p]=8'hed;p=p+1;mem[p]=use_madl?8'h7d:8'h7e;p=p+1;
    mem[p]=8'hfb;p=p+1; // EI, then JP (interrupt requested only on HALT)
    if(!origin_adl)begin mem[p]=8'h40;p=p+1;end
    mem[p]=8'hc3;p=p+1;mem[p]=start_pc[7:0];p=p+1;
    mem[p]=start_pc[15:8];p=p+1;if(origin_adl)mem[p]=start_pc[23:16];
    mem[start_pc]=8'h76;
    if(valid_call)begin
      mem[base_pc]=target[7:0];
      mem[base_pc+1]=target[15:8];
      if(long_entry)mem[base_pc+2]=target[23:16];
    end
    mem[ret_pc]=8'h76;
    if(valid)begin
      p=target;
      // RST00 ISR in bank 00 would overwrite bootstrap at 000000.
      // Install it after the core has left setup, at IRQ request.
      if(target!=0)begin
        if(use_madl)begin mem[p]=8'h5b;p=p+1;end
        mem[p]=8'hed;mem[p+1]=8'h4d;
      end
    end
    #37 resetb=1;
  end
  always @(negedge clkc) if(resetb)begin
    if(!requested && halt && dut.DATAPATH.pc_reg[15:0]==base_pc[15:0])begin
      requested<=1;int_req<=1;
      if(valid && target==0)begin
        if(use_madl)begin mem[0]=8'h5b;mem[1]=8'hed;mem[2]=8'h4d;end
        else begin mem[0]=8'hed;mem[1]=8'h4d;end
      end
    end
    if(iack) begin int_req<=0;ack_seen<=1;end
  end
  always @(posedge clkc)if(resetb && cpu_ce)begin
    cycles=cycles+1;
    if(cycles>20000)$fatal(1,"IM0 timeout %h state=%h",addr,dut.state_reg);
    if(wait_req)hold_left<=hold_left-1;
    if(iack&&!ack_prev)acks=acks+1;
    ack_prev=iack;
    if(dut.state_reg==`sINTB)begin
      if(!ack_seen || dut.DATAPATH.pc_reg!==base_pc)
        $fatal(1,"bad interrupted PC %h expected %h",dut.DATAPATH.pc_reg,base_pc);
    end
    if(mem_wr)begin
      if(!valid || addr!==top_sp-1-writes || writes>=frame_len ||
         dout!==frame_byte(addr-frame))
        $fatal(1,"IM0 bad push addr=%h value=%h count=%d",addr,dout,writes);
      mem[addr]=dout;writes=writes+1;
    end
    if(valid && ack_seen && ftch && mem_rd && addr==target)begin
      isr_seen=isr_seen+1;
      if(writes!=frame_len || adl!==long_entry || madl!==use_madl ||
         dut.DATAPATH.ief1_reg!==1'b0 || dut.DATAPATH.ief2_reg!==1'b0 ||
         dut.DATAPATH.spl_reg!==(long_entry?frame:SPL0) ||
         dut.DATAPATH.sp_reg!==(long_entry?SPS0:frame[15:0]))
        $fatal(1,"IM0 ISR entry wrong mode, IEF, SP, or frame");
    end
    if(mem_rd && !ftch && valid && addr>=frame && addr<top_sp)begin
      if(addr!==frame+reads)$fatal(1,"IM0 bad pop %h",addr);
      reads=reads+1;
    end
    if(ack_seen && !iack && ftch && mem_rd && addr==ret_pc)begin
      if(!requested || acks!=1 || hold_left!=0 || writes!=frame_len ||
         reads!=frame_len || isr_seen!=(valid?1:0) || adl!==origin_adl ||
         madl!==use_madl || dut.DATAPATH.spl_reg!==SPL0 ||
         dut.DATAPATH.sp_reg!==SPS0 || dut.DATAPATH.ief1_reg!==0 ||
         dut.DATAPATH.ief2_reg!==0 || dut.DATAPATH.im0_mixed!==0)
        $fatal(1,"IM0 final mode/frame/IEF mismatch opcode=%h writes=%d reads=%d ISR=%d",
          irq_opcode,writes,reads,isr_seen);
      $display("PASS IM0 mode=%d opcode=%h frame=%d WAIT=3",which,irq_opcode,frame_len);
      $finish;
    end
  end
endmodule
