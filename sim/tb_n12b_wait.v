`timescale 1ns/1ps
// Directed CPU-only WAIT-release bench. No MSX wrapper timing assumptions.
module tb_n12b_wait;
  reg clkc=0,resetb=0,cpu_ce=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce<=!cpu_ce;
  reg [7:0] mem[0:65535];
  wire [23:0] addr;
  wire [7:0] mbase;
  wire [7:0] din=addr<65536?mem[addr]:8'hff;
  wire adl,madl,mem_rd,mem_wr,ftch;
  reg [2:0] stalls=0;
  wire ed_op=dut.state_reg==`sDEC2 && dut.page_reg==`ED_PAGE &&
       (dut.inst_reg==8'h6d || dut.inst_reg==8'h6e || dut.inst_reg==8'h7d || dut.inst_reg==8'h7e);
  wire wait_req=ed_op && stalls<3;
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(wait_req),.dma_req(1'b0),.int_req(1'b0),.nmi_req(1'b0),.io_data_in(8'hff),.ivec_data_in(8'hff),
    .mem_data_in(din),.mem_addr_out(addr),.mem_rd(mem_rd),.mem_wr(mem_wr),.ftch_tran(ftch),
    .adl_mode(adl),.madl_mode(madl),.mbase(mbase));
  integer i,p,cycles=0,commits=0;
  reg [7:0] op,old_mb,old_a;
  reg old_madl;
  task emit(input [7:0] v);
    begin mem[p]=v;p=p+1;end
  endtask
  initial begin
    for(i=0;i<65536;i=i+1)mem[i]=0;
    p=0;emit(8'hf3);emit(8'h5b);emit(8'hc3);emit(0);emit(1);emit(0);
    p='h100;
    emit(8'h3e);emit(2);emit(8'hed);emit(8'h6d);
    emit(8'h3e);emit(8'ha5);emit(8'hed);emit(8'h6e);
    emit(8'hed);emit(8'h7d);emit(8'hed);emit(8'h7e);
    emit(8'h3e);emit(0);emit(8'hed);emit(8'h6d);
    emit(8'h3e);emit(8'ha5);emit(8'hed);emit(8'h6e);emit(8'h76);
    #37 resetb=1;
  end
  always @(posedge clkc) if(resetb && cpu_ce)begin
    cycles=cycles+1;
    if(cycles>10000)$fatal(1,"WAIT test timeout");
    if(mem_wr)$fatal(1,"unexpected write");
    if(ed_op && wait_req)begin
      stalls<=stalls+1;
      if(dut.DATAPATH.ed_ctrl_commit)$fatal(1,"commit during WAIT");
    end else if(ed_op)begin
      if(stalls!=3 || dut.wait_st!==1'b1 || dut.ld_ctrl!==1'b1 || adl!==1'b1)
        $fatal(1,"WAIT release was not exercised");
      op=dut.inst_reg;old_mb=mbase;old_a=dut.DATAPATH.aa_reg_out;old_madl=madl;
      commits=commits+1;stalls<=0;
      #1;
      if(mbase!==(op==8'h6d?old_a:old_mb))$fatal(1,"MB write missed on WAIT release");
      if(op==8'h6e && dut.DATAPATH.aa_reg_out!==old_mb)$fatal(1,"MB read missed on WAIT release");
      if(madl!==(op==8'h7d?1'b1:op==8'h7e?1'b0:old_madl))$fatal(1,"MADL commit missed on WAIT release");
    end else begin
      stalls<=0;
      if(dut.state_reg==`sHLTA)begin
        if(commits!=6 || mbase!==0 || madl!==0 || dut.DATAPATH.aa_reg_out!==0)$fatal(1,"bad final state");
        $display("PASS N12b accepted DEC2 WAIT-release: six commits");
        $finish;
      end
    end
  end
endmodule
