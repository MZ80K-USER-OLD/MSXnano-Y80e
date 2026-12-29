`timescale 1ns/1ps
// CPU-only mixed control regression. No hardware-vector modifications.
// Four origin/target mode combinations each for CALL, RST, CALL cc,
// untaken CALL cc and synthetic RETI/RETN frames. Both stacks cross
// a 64 KiB boundary; MBASE differs from the long PC bank.
module tb_mixed_control;
  reg clkc=0, resetb=0, cpu_ce=0;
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
  localparam [23:0] SPL0=24'h030001;
  localparam [15:0] SPS0=16'h0001;
  integer which,kind,i,p,cycles=0,n=0,writes=0,reads=0;
  reg origin,dest,skip,rst;
  reg [23:0] start_pc,return_pc,target_pc,spl;
  reg [15:0] sps;
  reg [23:0] wa[0:3],ra[0:3];
  reg [7:0] wd[0:3];
  reg target_seen=0,started=0;
  reg [7:0] call_prefix,return_prefix;
  task push_byte(input use_long,input [7:0] val);
    begin
      if(use_long)begin spl=spl-24'd1;wa[n]=spl;end
      else begin sps=sps-16'd1;wa[n]={8'h01,sps};end
      wd[n]=val;n=n+1;
    end
  endtask
  initial begin
    if(!$value$plusargs("case=%d",which))$fatal(1,"supply +case=0..23");
    if(which<0 || which>23)$fatal(1,"invalid case");
    kind=which/4;origin=(which%4)>=2;dest=(which%2)==1;
    rst=kind==1;skip=kind==3;
    start_pc=origin?24'h028100:24'h018100;
    target_pc=rst?(dest?24'h000008:24'h010008):
                     (dest?24'h028200:24'h018200);
    call_prefix=rst?(origin?(dest?8'h5b:8'h52):(dest?8'h49:8'h40)):
                    (origin?(dest?8'h5b:8'h49):(dest?8'h52:8'h40));
    return_prefix=dest?8'h5b:8'h49;
    for(i=0;i<262144;i=i+1)mem[i]=0;
    // Z80 SPS, then enter ADL and initialise SPL and MBASE.
    mem[0]=8'h31;mem[1]=1;mem[2]=0;
    mem[3]=8'h5b;mem[4]=8'hc3;mem[5]=0;mem[6]=1;mem[7]=1;
    p='h10100;
    mem[p]=8'h31;p=p+1;mem[p]=1;p=p+1;mem[p]=0;p=p+1;mem[p]=3;p=p+1;
    mem[p]=8'h3e;p=p+1;mem[p]=1;p=p+1;mem[p]=8'hed;p=p+1;mem[p]=8'h6d;p=p+1;
    if(!origin)begin mem[p]=8'h40;p=p+1;end
    mem[p]=8'hc3;p=p+1;mem[p]=start_pc[7:0];p=p+1;mem[p]=start_pc[15:8];p=p+1;
    if(origin)mem[p]=start_pc[23:16];
    p=start_pc;
    mem[p]=8'haf;p=p+1; // XOR A, Z=1, no stack accesses
    mem[p]=call_prefix;p=p+1;
    mem[p]=rst?8'hcf:skip?8'hc4:kind==2?8'hcc:8'hcd;p=p+1;
    if(!rst)begin
      mem[p]=target_pc[7:0];p=p+1;mem[p]=target_pc[15:8];p=p+1;
      if(dest)begin mem[p]=target_pc[23:16];p=p+1;end
    end
    return_pc=p;mem[p]=8'h76;
    p=target_pc;
    if(kind==2)begin
      // First conditional RET NZ not taken; subsequent RET Z taken.
      mem[p]=return_prefix;p=p+1;mem[p]=8'hc0;p=p+1;
    end
    mem[p]=return_prefix;p=p+1;
    if(kind>=4)begin mem[p]=8'hed;p=p+1;mem[p]=kind==4?8'h4d:8'h45;end
    else mem[p]=kind==2?8'hc8:8'hc9;
    spl=SPL0;sps=SPS0;
    if(!skip)begin
      if(dest && origin)push_byte(1,return_pc[23:16]);
      push_byte(dest,return_pc[15:8]);push_byte(dest,return_pc[7:0]);
      if(!dest && origin)push_byte(1,return_pc[23:16]);
      push_byte(1,{6'b0,1'b1,origin});
      // Return reads reverse in each individual stack; for short
      // destination, marker/PCU come before PCL/PCH as required.
      for(i=0;i<n;i=i+1)ra[i]=wa[n-1-i];
    end
    #37 resetb=1;
  end
  always @(posedge clkc)if(resetb && cpu_ce)begin
    cycles=cycles+1;
    if(cycles>20000)$fatal(1,"timeout pc=%h state=%h",addr,dut.state_reg);
    if(ftch && mem_rd && addr==start_pc)started=1;
    if(mem_wr)begin
      if(!started || writes>=n || addr!==wa[writes] || dout!==wd[writes])
        $fatal(1,"push addr=%h data=%h count=%d expected=%h/%h",addr,dout,writes,wa[writes],wd[writes]);
      if(addr>=262144)$fatal(1,"out of memory write");
      mem[addr]=dout;writes=writes+1;
    end
    if(started && !skip && ftch && mem_rd && addr==target_pc)begin
      if(adl!==dest || writes!=n || dut.DATAPATH.spl_reg!==spl ||
         dut.DATAPATH.sp_reg!==sps)$fatal(1,"call/rst target mode or frame");
      target_seen=1;
    end
    if(target_seen && mem_rd && !ftch && dut.DATAPATH.mixed_ret)begin
      if(reads>=n || addr!==ra[reads])$fatal(1,"pop address %h count=%d expected=%h",addr,reads,ra[reads]);
      reads=reads+1;
    end
    if(started && ftch && mem_rd && addr==return_pc)begin
      if(adl!==origin || dut.DATAPATH.spl_reg!==SPL0 || dut.DATAPATH.sp_reg!==SPS0 ||
         writes!=n || reads!=n || target_seen!==!skip)
        $fatal(1,"return mode/stack/frame mismatch w=%d r=%d n=%d mode=%b",writes,reads,n,adl);
      $display("PASS mixed case %d writes=%d reads=%d",which,writes,reads);$finish;
    end
  end
endmodule
