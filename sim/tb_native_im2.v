`timescale 1ns/1ps
// Native ADL, MADL=0, external IM2 injection during LDIR. No MSX wrapper.
// Verify vector table crossing 64KiB, exact 3-byte PC frame and resume.
module tb_native_im2;
  reg clkc=0, resetb=0, cpu_ce=0;
  reg int_req=0, nmi_req=0;
  reg [7:0] ivec=8'hff;
  always #5 clkc=~clkc;
  always @(negedge clkc) cpu_ce <= !cpu_ce;
  reg [7:0] mem [0:262143];
  wire [23:0] addr;
  wire [7:0] dout, mbase;
  wire [7:0] din = addr<262144 ? mem[addr] : 8'hff;
  wire mem_rd, mem_wr, ftch, iack, adl_mode;
  y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
    .wait_req(1'b0),.dma_req(1'b0),.int_req(int_req),.nmi_req(nmi_req),
    .io_data_in(8'hff),.ivec_data_in(ivec),.mem_data_in(din),
    .mem_addr_out(addr),.mem_data_out(dout),.mem_rd(mem_rd),.mem_wr(mem_wr),
    .ftch_tran(ftch),.iack_tran(iack),.adl_mode(adl_mode),.mbase(mbase));
  integer which,i,j,p,cycles=0,rewinds=0,vector_seen=0;
  reg [23:0] start_pc,after_pc,vector_pc,vector_base;
  integer vec_reads=0;
  reg use_nmi,pref,enabled_before;
  reg requested=0,ack_seen=0;
  localparam [23:0] SP0=24'h030001;
  localparam [23:0] SRC=24'h038000, DST=24'h038100;
  reg [2:0] frame_written=0;
  initial begin
    if(!$value$plusargs("case=%d",which)) $fatal(1,"Supply +case=0..3");
    if(which<0 || which>3) $fatal(1,"invalid case");
    use_nmi=0; pref=(which>=2);
    ivec=which[0]?8'hff:8'hfe;
    enabled_before=1;
    start_pc=pref?24'h010280:24'h010200;
    after_pc=start_pc+(pref?3:2);
    vector_pc=24'h030120;
    vector_base={16'h01ff,ivec};
    // Disjoint vector table, code, ISR and stack regions.
    for(i=0;i<262144;i=i+1) mem[i]=0;
    // Z80 SP initialization and JP.LIL to private program.
    mem[0]=8'h31;mem[1]=0;mem[2]=8'hf0;
    mem[3]=8'h5b;mem[4]=8'hc3;mem[5]=0;mem[6]=1;mem[7]=1;
    p='h10100;
    mem[p]=8'h31;p=p+1;
    mem[p]=1;p=p+1;mem[p]=0;p=p+1;mem[p]=3;p=p+1;
    mem[p]=8'h3e;p=p+1;mem[p]=3;p=p+1;mem[p]=8'hed;p=p+1;mem[p]=8'h6d;p=p+1;
    mem[p]=8'h21;p=p+1;mem[p]=8'hff;p=p+1;mem[p]=8'h01;p=p+1;mem[p]=8'h55;p=p+1;
    mem[p]=8'hed;p=p+1;mem[p]=8'hc7;p=p+1; // LD I,HL
    mem[p]=8'hed;p=p+1;mem[p]=8'h5e;p=p+1; // IM 2
    mem[p]=8'h21;p=p+1;mem[p]=0;p=p+1;mem[p]=8'h80;p=p+1;mem[p]=3;p=p+1;
    mem[p]=8'h11;p=p+1;mem[p]=0;p=p+1;mem[p]=8'h81;p=p+1;mem[p]=3;p=p+1;
    mem[p]=8'h01;p=p+1;mem[p]=5;p=p+1;mem[p]=0;p=p+1;mem[p]=0;p=p+1;
    mem[p]=enabled_before?8'hfb:8'hf3;p=p+1;
    mem[p]=8'hc3;p=p+1;mem[p]=start_pc[7:0];p=p+1;
    mem[p]=start_pc[15:8];p=p+1;mem[p]=start_pc[23:16];
    p=start_pc;
    if(pref) begin mem[p]=8'h5b;p=p+1;end
    mem[p]=8'hed;mem[p+1]=8'hb0;mem[after_pc]=8'h76;
    // 3-byte IM2 vector spans the 01/02 bank boundary; ISR in bank 03.
    mem[vector_base]=vector_pc[7:0];
    mem[vector_base+1]=vector_pc[15:8];
    mem[vector_base+2]=vector_pc[23:16];
    mem[vector_pc]=8'hed;mem[vector_pc+1]=8'h4d;
    for(i=0;i<5;i=i+1) begin mem[SRC+i]=8'h70+i;mem[DST+i]=8'h00;end
    #37 resetb=1;
  end
  wire [23:0] actual_sp=SP0;
  wire [23:0] actual_frame=actual_sp-24'd3;
  always @(negedge clkc) if(resetb) begin
    if(!requested && dut.state_reg==`sDEC2 && dut.page_reg==`ED_PAGE &&
       dut.inst_reg==8'hb0) begin
      requested<=1;
      if(use_nmi)nmi_req<=1;else int_req<=1;
    end
    if(nmi_req && dut.DATAPATH.valid_nmi)nmi_req<=0;
    if(iack) begin int_req<=0;ack_seen<=1;end
  end
  always @(posedge clkc) if(resetb && cpu_ce) begin
    cycles=cycles+1;
    if(cycles>30000)$fatal(1,"timeout addr %h state %h",addr,dut.state_reg);
    if(mem_wr) begin
      if(addr>=262144)$fatal(1,"write outside memory %h",addr);
      mem[addr]=dout;
      if(addr>=actual_frame && addr<actual_sp) begin
        if(dout!==start_pc[(addr-actual_frame)*8+:8])$fatal(1,"stack PC byte %h=%h",addr,dout);
        frame_written[addr-actual_frame]=1'b1;
      end
    end
    if(dut.DATAPATH.block_pc_rewind) begin
      if(dut.DATAPATH.restart_pc!==start_pc || dut.DATAPATH.addr_reg_in!==start_pc)
        $fatal(1,"IRQ repeat PC mismatch");
      rewinds=rewinds+1;
    end
    if(mem_rd && !ftch && addr>=vector_base && addr<=vector_base+2) begin
      if(frame_written!==3'b111 || addr!==vector_base+vec_reads)
        $fatal(1,"wrong IM2 vector read sequence addr=%h count=%d frame=%b",addr,vec_reads,frame_written);
      vec_reads=vec_reads+1;
    end
    if(ftch && mem_rd && addr==vector_pc) begin
      vector_seen=vector_seen+1;
      if(vec_reads!=3 || dut.DATAPATH.ii_reg!==16'h01ff || dut.DATAPATH.spl_reg!==actual_frame || frame_written!==3'b111 ||
         dut.DATAPATH.sp_reg!==16'hf000 || mbase!==8'h03 || adl_mode!==1'b1)
        $fatal(1,"interrupt entry failed: SPL=%h frame=%b",dut.DATAPATH.spl_reg,frame_written);
    end
    if(ftch && mem_rd && addr==after_pc) begin
      if(!requested || !ack_seen || vec_reads!=3 || vector_seen!=1 || rewinds!=1 ||
         dut.DATAPATH.spl_reg!==actual_sp || dut.DATAPATH.sp_reg!==16'hf000 ||
         dut.DATAPATH.bc_long!==24'h000000 || adl_mode!==1'b1 ||
         dut.DATAPATH.ief1_reg!==(use_nmi&&enabled_before) ||
         dut.DATAPATH.ief2_reg!==(use_nmi&&enabled_before))
        $fatal(1,"IRQ finish failed: ack=%b vector=%d rewind=%d SP=%h",
          ack_seen,vector_seen,rewinds,dut.DATAPATH.spl_reg);
      for(j=0;j<5;j=j+1)if(mem[DST+j]!==mem[SRC+j])$fatal(1,"LDIR data mismatch %d",j);
      $display("PASS native IM2 case %0d",which);
      $finish;
    end
  end
endmodule
