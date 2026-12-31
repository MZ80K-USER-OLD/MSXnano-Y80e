`timescale 1ns/1ps
// Directed CPU-only branch bank check. 5 suffixes x 2 directions x
// (JR + 4 conditional branches both outcomes + DJNZ both outcomes).
module tb_n12c1_rel;
  reg clkc=0,resetb=0,cpu_ce=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce<=!cpu_ce;
  reg [7:0] mem[0:196607];
  wire [23:0] addr;
  wire [7:0] din=addr<196608?mem[addr]:8'hff;
  wire adl,ftch,mem_rd,mem_wr;
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(1'b0),.dma_req(1'b0),.int_req(1'b0),.nmi_req(1'b0),
    .io_data_in(8'hff),.ivec_data_in(8'hff),.mem_data_in(din),
    .mem_addr_out(addr),.ftch_tran(ftch),.mem_rd(mem_rd),.mem_wr(mem_wr),
    .adl_mode(adl));
  integer which,kind,dir,pre,i,p,cycles=0;
  reg [7:0] px,op,disp;
  reg taken,seen=0;
  reg [23:0] start,after_pc,target,alias_pc,expected;
  task emit(input [7:0] v);begin mem[p]=v;p=p+1;end endtask
  initial begin
    if(!$value$plusargs("case=%d",which))$fatal(1,"supply case 0..109");
    if(which<0 || which>=110)$fatal(1,"bad case");
    pre=which/22;dir=(which%22)/11;kind=which%11;
    case(pre)
      1:px=8'h40;2:px=8'h49;3:px=8'h52;4:px=8'h5b;default:px=0;
    endcase
    taken=(kind==0)||((kind%2)==0);
    case(kind)
      0:op=8'h18;1,2:op=8'h20;3,4:op=8'h28;
      5,6:op=8'h30;7,8:op=8'h38;9,10:op=8'h10;
    endcase
    start=dir?24'h020018:24'h01fff0;
    after_pc=start+(pre==0?2:3);
    target=dir?24'h01fff0:24'h020010;
    alias_pc={start[23:16],target[15:0]};
    disp=target-after_pc;
    expected=taken?target:after_pc;
    for(i=0;i<196608;i=i+1)mem[i]=0;
    p=0;emit(8'hf3);emit(8'h5b);emit(8'hc3);emit(0);emit(1);emit(1);
    p='h10100;
    if(op==8'h10)begin emit(8'h06);emit(taken?2:1);end
    else if(op!=8'h18)begin
      if(taken==(op==8'h28 || op==8'h30))emit(8'haf);
      else begin emit(8'h3e);emit(8'h80);emit(8'hb7);emit(8'h37);end
    end
    emit(8'hc3);emit(start[7:0]);emit(start[15:8]);emit(start[23:16]);
    p=start;if(pre!=0)emit(px);emit(op);emit(disp);
    mem[target]=8'h76;mem[alias_pc]=8'h76;mem[after_pc]=8'h76;
    #37 resetb=1;
  end
  always @(posedge clkc) if(resetb && cpu_ce)begin
    cycles=cycles+1;
    if(cycles>3000)$fatal(1,"timeout case %0d addr %h",which,addr);
    if(mem_wr)$fatal(1,"unexpected memory write");
    if(adl && dut.state_reg==`sOF1B && dut.inst_reg==op)seen=1;
    if(seen && ftch && mem_rd && dut.state_reg==`sIF1B &&
        (addr==target || addr==alias_pc || addr==after_pc))begin
      if(addr!==expected || !adl)$fatal(1,"case %0d expected %h actual %h",which,expected,addr);
      if(op==8'h10 && dut.DATAPATH.bc_long[15:8] !== (taken?8'h01:8'h00))
        $fatal(1,"DJNZ B count");
      $display("PASS case %0d PC %h",which,addr);
      $finish;
    end
  end
endmodule
