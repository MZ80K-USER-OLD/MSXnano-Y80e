`timescale 1ns/1ps
module tb_control_n4b;
  reg [7:0] inst; reg [3:0] page; reg [`STATE_IDX:0] state; reg [9:0] flags;
  wire [15:0] pair = {(4'b0001 << inst[7:6]),(4'b0001 << inst[5:4]),(4'b0001 << inst[3:2]),(4'b0001 << inst[1:0])};
  wire [3:0] pre = {(inst==8'hfd),(inst==8'hed),(inst==8'hdd),(inst==8'hcb)};
  wire [3:0] a_page_sel, b_page_sel;
  wire a_ld_page, b_ld_page;
  wire a_ld_wait, b_ld_wait;
  wire [`STATE_IDX:0] a_state_nxt, b_state_nxt;
  wire [`TTYPE_IDX:0] a_tran_sel, b_tran_sel;
  wire a_rd_nxt, b_rd_nxt;
  wire [`WREG_IDX:0] a_wr_addr, b_wr_addr;
  wire a_sflg_en, b_sflg_en;
  wire a_zflg_en, b_zflg_en;
  wire [`HFLG_IDX:0] a_hflg_ctl, b_hflg_ctl;
  wire [`PFLG_IDX:0] a_pflg_ctl, b_pflg_ctl;
  wire [`NFLG_IDX:0] a_nflg_ctl, b_nflg_ctl;
  wire a_cflg_en, b_cflg_en;
  wire [`TFLG_IDX:0] a_tflg_ctl, b_tflg_ctl;
  control dut (
    .inst_reg(inst),
    .page_reg(page),
    .state_reg(state),
    .opcode_pair(pair),
    .carry_bit(flags[0]),
    .par_bit(flags[1]),
    .sign_bit(flags[2]),
    .zero_bit(flags[3]),
    .dmar_reg(flags[4]),
    .intr_reg(flags[5]),
    .int_req(flags[6]),
    .tflg_reg(flags[7]),
    .xhlt_reg(flags[8]),
    .vector_int(flags[9]),
    .page_sel(a_page_sel),
    .ld_page(a_ld_page),
    .ld_wait(a_ld_wait),
    .state_nxt(a_state_nxt),
    .tran_sel(a_tran_sel),
    .rd_nxt(a_rd_nxt),
    .wr_addr(a_wr_addr),
    .sflg_en(a_sflg_en),
    .zflg_en(a_zflg_en),
    .hflg_ctl(a_hflg_ctl),
    .pflg_ctl(a_pflg_ctl),
    .nflg_ctl(a_nflg_ctl),
    .cflg_en(a_cflg_en),
    .tflg_ctl(a_tflg_ctl),
    .opcode_prefix(pre)
  );
  control_n4a_ref reference (
    .inst_reg(inst),
    .page_reg(page),
    .state_reg(state),
    .opcode_pair(pair),
    .carry_bit(flags[0]),
    .par_bit(flags[1]),
    .sign_bit(flags[2]),
    .zero_bit(flags[3]),
    .dmar_reg(flags[4]),
    .intr_reg(flags[5]),
    .int_req(flags[6]),
    .tflg_reg(flags[7]),
    .xhlt_reg(flags[8]),
    .vector_int(flags[9]),
    .page_sel(b_page_sel),
    .ld_page(b_ld_page),
    .ld_wait(b_ld_wait),
    .state_nxt(b_state_nxt),
    .tran_sel(b_tran_sel),
    .rd_nxt(b_rd_nxt),
    .wr_addr(b_wr_addr),
    .sflg_en(b_sflg_en),
    .zflg_en(b_zflg_en),
    .hflg_ctl(b_hflg_ctl),
    .pflg_ctl(b_pflg_ctl),
    .nflg_ctl(b_nflg_ctl),
    .cflg_en(b_cflg_en),
    .tflg_ctl(b_tflg_ctl)
  );
  reg [`STATE_IDX:0] states [0:31];
  integer i,j,k,f,count;
  initial begin
    count=0;
    states[0]=`sRST;
    states[1]=`sDEC1;
    states[2]=`sIF2B;
    states[3]=`sDEC2;
    states[4]=`sOF1B;
    states[5]=`sOF2A;
    states[6]=`sOF2B;
    states[7]=`sIF3A;
    states[8]=`sIF3B;
    states[9]=`sADR1;
    states[10]=`sADR2;
    states[11]=`sRD1A;
    states[12]=`sRD1B;
    states[13]=`sRD2A;
    states[14]=`sRD2B;
    states[15]=`sWR1A;
    states[16]=`sWR1B;
    states[17]=`sWR2A;
    states[18]=`sWR2B;
    states[19]=`sBLK1;
    states[20]=`sBLK2;
    states[21]=`sPCA;
    states[22]=`sPCO;
    states[23]=`sIF1A;
    states[24]=`sIF1B;
    states[25]=`sINTA;
    states[26]=`sINTB;
    states[27]=`sHLTA;
    states[28]=`sHLTB;
    states[29]=`sDMA1;
    states[30]=`sDMA2;
    states[31]=`sRSTE;
    for(i=0;i<32;i=i+1) for(j=0;j<16;j=j+1) for(k=0;k<256;k=k+1) for(f=0;f<32;f=f+1) begin
      state=states[i]; page=j; inst=k;
      // All ALU flags; all DMA/IRQ/temp combinations; and HALT/vector conditions.
      if (f<16) flags={6'b0,f[3:0]};
      else if (f<24) flags={2'b0,f[2],1'b0,f[1:0],4'b0};
      else flags={f[2],f[1],1'b0,f[0],6'b0};
      #1;
      if ({a_page_sel,a_ld_page,a_ld_wait,a_state_nxt,a_tran_sel,a_rd_nxt,a_wr_addr,a_sflg_en,a_zflg_en,a_hflg_ctl,a_pflg_ctl,a_nflg_ctl,a_cflg_en,a_tflg_ctl} !== {b_page_sel,b_ld_page,b_ld_wait,b_state_nxt,b_tran_sel,b_rd_nxt,b_wr_addr,b_sflg_en,b_zflg_en,b_hflg_ctl,b_pflg_ctl,b_nflg_ctl,b_cflg_en,b_tflg_ctl})
        $fatal(1,"Control mismatch state=%h page=%h inst=%h flags=%h",state,page,inst,flags);
      count=count+1;
    end
    $display("PASS %0d control vectors", count); $finish;
  end
endmodule
