`timescale 1ns/1ps
module tb_control_n4a;
  reg [7:0] inst; reg [3:0] page; reg [`STATE_IDX:0] state; reg [4:0] flags;
  wire [15:0] pair = {(4'b0001 << inst[7:6]),(4'b0001 << inst[5:4]),(4'b0001 << inst[3:2]),(4'b0001 << inst[1:0])};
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
    .carry_bit(flags[0]),
    .par_bit(flags[1]),
    .sign_bit(flags[2]),
    .zero_bit(flags[3]),
    .vector_int(flags[4]),
    .dmar_reg(1'b0),
    .intr_reg(1'b0),
    .int_req(1'b0),
    .tflg_reg(1'b0),
    .xhlt_reg(1'b0),
    .wr_addr(a_wr_addr),
    .sflg_en(a_sflg_en),
    .zflg_en(a_zflg_en),
    .hflg_ctl(a_hflg_ctl),
    .pflg_ctl(a_pflg_ctl),
    .nflg_ctl(a_nflg_ctl),
    .cflg_en(a_cflg_en),
    .tflg_ctl(a_tflg_ctl),
    .opcode_pair(pair),
    .opcode_prefix({(inst==8'hfd),(inst==8'hed),(inst==8'hdd),(inst==8'hcb)})
  );
  control_n3d_ref reference (
    .inst_reg(inst),
    .page_reg(page),
    .state_reg(state),
    .carry_bit(flags[0]),
    .par_bit(flags[1]),
    .sign_bit(flags[2]),
    .zero_bit(flags[3]),
    .vector_int(flags[4]),
    .dmar_reg(1'b0),
    .intr_reg(1'b0),
    .int_req(1'b0),
    .tflg_reg(1'b0),
    .xhlt_reg(1'b0),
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
      state=states[i]; page=j; inst=k; flags=f; #1;
      if ({a_wr_addr,a_sflg_en,a_zflg_en,a_hflg_ctl,a_pflg_ctl,a_nflg_ctl,a_cflg_en,a_tflg_ctl} !== {b_wr_addr,b_sflg_en,b_zflg_en,b_hflg_ctl,b_pflg_ctl,b_nflg_ctl,b_cflg_en,b_tflg_ctl})
        $fatal(1,"Control mismatch state=%h page=%h inst=%h flags=%h",state,page,inst,flags);
      count=count+1;
    end
    $display("PASS %0d control vectors", count); $finish;
  end
endmodule
