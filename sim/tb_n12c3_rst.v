// CPU-only test; flat private RAM, no real MSX BIOS mapping.
// 96 cases: each of eight vectors, ADL origin 0/1, MADL 0/1,
// bare/explicit-short/explicit-long RST. Both stack pointers cross
// a low-word boundary; guards verify byte order and restored modes.
`timescale 1ns/1ps
module tb_n12c3_rst;
  reg clkc=0, resetb=0, cpu_ce=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce<=!cpu_ce;
  reg [7:0] mem[0:262143];
  wire [23:0] addr;
  wire [7:0] dout, mb;
  wire [7:0] din=addr<262144?mem[addr]:8'hff;
  wire mem_rd,mem_wr,ftch,adl;
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(1'b0),.dma_req(1'b0),.int_req(1'b0),.nmi_req(1'b0),
    .io_data_in(8'hff),.ivec_data_in(8'hff),.mem_data_in(din),
    .mem_addr_out(addr),.mem_data_out(dout),.mem_rd(mem_rd),.mem_wr(mem_wr),
    .ftch_tran(ftch),.adl_mode(adl),.mbase(mb));
  localparam [23:0] SPL0=24'h030001;
  localparam [15:0] SPS0=16'h0000;
  integer which,kind,vector,i,p,cycles=0,n=0,writes=0,reads=0;
  reg origin,dest,madl,mixed;
  reg [23:0] start_pc,return_pc,target_pc,spl;
  reg [15:0] sps;
  reg [23:0] wa[0:3],ra[0:3];
  reg [7:0] wd[0:3];
  reg target_seen=0,started=0;
  reg [7:0] prefix,ret_prefix,opcode;
  task push_byte(input use_long,input [7:0] val);
    begin
      if(use_long)begin spl=spl-24'd1;wa[n]=spl;end
      else begin sps=sps-16'd1;wa[n]={8'h01,sps};end
      wd[n]=val;n=n+1;
    end
  endtask
  initial begin
    if(!$value$plusargs("case=%d",which))$fatal(1,"supply +case=0..95");
    if(which<0 || which>95)$fatal(1,"invalid case");
    vector=which%8;kind=(which/8)%3;madl=((which/24)%2)!=0;origin=which>=48;
    dest=kind==0?origin:kind==2;mixed=madl||kind!=0;
    prefix=origin?(dest?8'h5b:8'h52):(dest?8'h49:8'h40);
    ret_prefix=dest?8'h5b:8'h49;
    opcode=8'hc7+(vector*8);
    start_pc=origin?24'h028100:24'h018100;
    target_pc=(dest?24'h000000:24'h010000)+(vector*8);
    for(i=0;i<262144;i=i+1)mem[i]=0;
    // Boot in Z80, init SPS, then set SPL & MBASE and requested MADL.
    mem[0]=8'h31;mem[1]=0;mem[2]=0;
    mem[3]=8'h5b;mem[4]=8'hc3;mem[5]=0;mem[6]=1;mem[7]=1;
    p='h10100;
    mem[p]=8'h31;p=p+1;mem[p]=1;p=p+1;mem[p]=0;p=p+1;mem[p]=3;p=p+1;
    mem[p]=8'h3e;p=p+1;mem[p]=1;p=p+1;mem[p]=8'hed;p=p+1;mem[p]=8'h6d;p=p+1;
    mem[p]=8'hed;p=p+1;mem[p]=madl?8'h7d:8'h7e;p=p+1;
    if(!origin)begin mem[p]=8'h40;p=p+1;end
    mem[p]=8'hc3;p=p+1;mem[p]=start_pc[7:0];p=p+1;mem[p]=start_pc[15:8];p=p+1;
    if(origin)mem[p]=start_pc[23:16];
    p=start_pc;
    if(kind!=0)begin mem[p]=prefix;p=p+1;end
    mem[p]=opcode;p=p+1;return_pc=p;mem[p]=8'h76;
    spl=SPL0;sps=SPS0;
    if(origin&&dest)push_byte(1,return_pc[23:16]);
    push_byte(dest,return_pc[15:8]);push_byte(dest,return_pc[7:0]);
    if(origin&&!dest)push_byte(1,return_pc[23:16]);
    if(mixed)push_byte(1,{6'b0,1'b1,origin});
    for(i=0;i<n;i=i+1)ra[i]=wa[n-1-i];
    #37 resetb=1;
  end
  always @(posedge clkc)if(resetb&&cpu_ce)begin
    cycles=cycles+1;
    if(cycles>20000)$fatal(1,"timeout pc=%h state=%h",addr,dut.state_reg);
    if(ftch&&mem_rd&&addr==start_pc&&!started)begin
      started=1;
      // Install synthetic vector AFTER startup fetch. RST00 cannot
      // overwrite the bootstrap instructions before they execute.
      if(mixed)begin mem[target_pc]=ret_prefix;mem[target_pc+1]=8'hc9;end
      else mem[target_pc]=8'hc9;
    end
    if(mem_wr)begin
      if(!started||writes>=n||addr!==wa[writes]||dout!==wd[writes])
        $fatal(1,"push addr=%h data=%h count=%d expected=%h/%h",addr,dout,writes,wa[writes],wd[writes]);
      if(addr>=262144)$fatal(1,"out of memory write");
      mem[addr]=dout;writes=writes+1;
    end
    if(started&&ftch&&mem_rd&&addr==target_pc)begin
      if(adl!==dest||writes!=n||dut.DATAPATH.spl_reg!==spl||
         dut.DATAPATH.sp_reg!==sps||dut.DATAPATH.madl_mode!==madl||
         mb!==8'h01)$fatal(1,"RST target/mode/frame mismatch");
      target_seen=1;
    end
    if(target_seen&&mem_rd&&!ftch)begin
      if(reads>=n||addr!==ra[reads])
        $fatal(1,"pop addr=%h count=%d expected=%h",addr,reads,ra[reads]);
      reads=reads+1;
    end
    if(started&&ftch&&mem_rd&&addr==return_pc)begin
      if(adl!==origin||dut.DATAPATH.spl_reg!==SPL0||dut.DATAPATH.sp_reg!==SPS0||
         writes!=n||reads!=n||!target_seen||dut.DATAPATH.madl_mode!==madl||mb!==8'h01)
        $fatal(1,"RST return mismatch w=%d r=%d n=%d mode=%b",writes,reads,n,adl);
      $display("PASS RST case %d vector=%h origin=%b dest=%b MADL=%b frame=%d",which,target_pc,origin,dest,madl,n);
      $finish;
    end
  end
endmodule
