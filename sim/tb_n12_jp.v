`timescale 1ns/1ps
// Standalone CPU test: all conditional + indirect prefixed JP modes,
// nonzero MBASE and a distinct native PC bank. Not a board ROM.
module tb_n12_jp;
  reg clkc=0,resetb=0,cpu_ce=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce<=!cpu_ce;
  reg [7:0] mem[0:262143];
  wire [23:0] addr;
  wire [7:0] dout,mbase;
  wire [7:0] din=addr<262144?mem[addr]:8'hff;
  wire mem_rd,mem_wr,ftch,adl;
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(1'b0),.dma_req(1'b0),.int_req(1'b0),.nmi_req(1'b0),
    .io_data_in(8'hff),.ivec_data_in(8'hff),.mem_data_in(din),
    .mem_addr_out(addr),.mem_data_out(dout),.mem_rd(mem_rd),.mem_wr(mem_wr),
    .ftch_tran(ftch),.adl_mode(adl),.mbase(mbase));
  integer which,i,p,cc,rr,cycles=0;
  reg origin,dest,taken,indirect,xor_true,expected_mode;
  reg [23:0] start_pc,expected_pc,target_pc;
  reg started=0;
  task emit(input [7:0] x);
    begin mem[p]=x;p=p+1;end
  endtask
  task jump_long(input [23:0] target);
    begin emit(8'h5b);emit(8'hc3);emit(target[7:0]);emit(target[15:8]);emit(target[23:16]);end
  endtask
  initial begin
    if(!$value$plusargs("case=%d",which))$fatal(1,"supply +case=0..75");
    if(which<0 || which>=76)$fatal(1,"invalid case");
    indirect=which>=64;
    if(indirect)begin
      i=which-64;origin=i/6;dest=(i%6)/3;rr=i%3;taken=1;cc=0;
    end else begin
      origin=which/32;dest=(which%32)/16;taken=(which%16)/8;cc=which%8;rr=0;
    end
    start_pc=origin?24'h028100:24'h018100;
    target_pc=dest?24'h028200:24'h018200;
    for(i=0;i<262144;i=i+1)mem[i]=0;
    p=0;emit(8'h31);emit(8'h00);emit(8'hf0);jump_long(24'h010100);
    p='h10100;emit(8'h31);emit(8'h00);emit(8'hf0);emit(8'h03);
    emit(8'h3e);emit(8'h01);emit(8'hed);emit(8'h6d); // MB=1
    emit(8'h21);emit(8'h00);emit(8'h82);emit(8'h02);
    emit(8'hdd);emit(8'h21);emit(8'h00);emit(8'h82);emit(8'h02);
    emit(8'hfd);emit(8'h21);emit(8'h00);emit(8'h82);emit(8'h02);
    if(origin)jump_long(start_pc);
    else begin emit(8'h40);emit(8'hc3);emit(start_pc[7:0]);emit(start_pc[15:8]);end
    p=start_pc;
    if(indirect)begin
      emit(dest?(origin?8'h5b:8'h49):(origin?8'h52:8'h40));
      if(rr==1)emit(8'hdd);if(rr==2)emit(8'hfd);
      emit(8'he9);
    end else begin
      xor_true=cc==1||cc==2||cc==5||cc==6;
      if(taken==xor_true)emit(8'haf);
      else begin emit(8'h3e);emit(8'h80);emit(8'hb7);emit(8'h37);end
      emit(dest?8'h5b:8'h40);emit(8'hc2+8*cc);
      emit(target_pc[7:0]);emit(target_pc[15:8]);if(dest)emit(target_pc[23:16]);
    end
    expected_pc=taken?target_pc:p;
    expected_mode=taken?dest:origin;
    mem[p]=8'h76;
    mem[target_pc]=8'h76;
    #37 resetb=1;
  end
  always @(posedge clkc) if(resetb && cpu_ce)begin
    cycles=cycles+1;
    if(cycles>20000)$fatal(1,"timeout case=%d addr=%h state=%h",which,addr,dut.state_reg);
    if(ftch && mem_rd && addr==start_pc)started=1;
    if(mem_wr)$fatal(1,"JP must not write memory: %h",addr);
    if(started && ftch && mem_rd && addr==expected_pc)begin
      if(adl!==expected_mode || mbase!==8'h01 ||
        dut.DATAPATH.sp_reg!==16'hf000 || dut.DATAPATH.spl_reg!==24'h03f000)
        $fatal(1,"target mode/MB/SP mismatch case=%d addr=%h adl=%b",which,addr,adl);
      $display("PASS N12 case=%0d target=%h ADL=%b",which,addr,adl);
      $finish;
    end
  end
endmodule
