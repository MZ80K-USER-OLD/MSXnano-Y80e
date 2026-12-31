`timescale 1ns/1ps
// Directed pending-latch injection, not an end-to-end external IRQ source.
// Test actual width continuation arbitration, fetch and register result
// for both origins, all four widths and IRQ/DMA/both pending.
module tb_n12b_prefix;
  reg clkc=0,resetb=0,cpu_ce=0;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce<=!cpu_ce;
  reg [7:0] mem[0:65535];
  wire [23:0] addr;
  wire [7:0] din=addr<65536?mem[addr]:8'hff;
  wire adl,mem_wr,ftch,iack,dma_ack,t1;
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(1'b0),.dma_req(1'b0),.int_req(1'b0),.nmi_req(1'b0),.io_data_in(8'hff),.ivec_data_in(8'hff),
    .mem_data_in(din),.mem_addr_out(addr),.mem_wr(mem_wr),.ftch_tran(ftch),.iack_tran(iack),
    .dma_ack(dma_ack),.t1(t1),.adl_mode(adl));
  integer which,i,p,origin,kind,cycles=0,done=0;
  reg [7:0] px;
  reg [23:0] expected;
  reg injected=0,active=0;
  task emit(input [7:0] v);begin mem[p]=v;p=p+1;end endtask
  initial begin
    if(!$value$plusargs("case=%d",which))$fatal(1,"supply +case=0..23");
    if(which<0 || which>=24)$fatal(1,"bad case");
    origin=which/12;kind=which%3;
    case((which%12)/3)
      0:px=8'h40;
      1:px=8'h49;
      2:px=8'h52;
      3:px=8'h5b;
    endcase
    expected=px[3]?(px[4]?24'h3c5678:24'h005678):(origin?24'h045678:24'h005678);
    for(i=0;i<65536;i=i+1)mem[i]=0;
    p=0;emit(8'hf3);
    if(origin)begin emit(8'h5b);emit(8'hc3);emit(0);emit(1);emit(0);p='h100;end
    emit(8'h01);emit(8'h34);emit(8'h12);if(origin)emit(8'h04);
    emit(8'h3e);emit(8'h69);
    emit(px);emit(8'h01);emit(8'h78);emit(8'h56);if(px[4])emit(8'h3c);
    emit(8'h3c);emit(8'h76);
    #37 resetb=1;
  end
  // Inject at the top-level request nets only. The physical request
  // sources are held low. Release once the masked IF1B edge is tested.
  always @(negedge clkc)if(resetb && !injected &&
          dut.state_reg==`sIF1B && dut.prefix_pending &&
          dut.inst_reg==px && adl==origin)begin
    if(kind==0 || kind==2)force dut.intr_reg=1'b1;
    if(kind==1 || kind==2)force dut.dmar_reg=1'b1;
    injected=1;active=1;
  end
  always @(posedge clkc)if(resetb && cpu_ce)begin
    cycles=cycles+1;
    if(cycles>15000)$fatal(1,"prefix test timeout");
    if(mem_wr)$fatal(1,"unexpected write");
    if(active)begin
      if(dut.state_reg!==`sIF1B || dut.boundary_dmar!==0 || dut.boundary_intr!==0 ||
         dut.tran_sel!==`TRAN_IF || dut.output_inh!==0)
        $fatal(1,"prefix continuation arbitration broken");
      #1;
      if(dut.state_reg!==`sDEC1 || dut.inst_reg!==8'h01 || dut.prefix_pending!==0 ||
         iack!==0 || dma_ack!==0 || ftch!==1 || t1!==1)
        $fatal(1,"prefix continuation fetch was lost");
      if(kind==0 || kind==2)release dut.intr_reg;
      if(kind==1 || kind==2)release dut.dmar_reg;
      active=0;done=1;
    end else if(dut.state_reg==`sHLTA)begin
      if(!done || dut.DATAPATH.bc_long!==expected ||
         dut.DATAPATH.aa_reg_out!==8'h6a || adl!==origin[0])
        $fatal(1,"prefix operand result mismatch");
      $display("PASS directed N12b prefix case=%0d",which);$finish;
    end
  end
endmodule
