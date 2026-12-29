`timescale 1ns/1ps
module tb_com;
 reg clkc=0, resetb=0, cpu_ce=0;
 always #5 clkc=~clkc;
 always @(negedge clkc) cpu_ce <= !cpu_ce;
 wire [23:0] addr;
 wire [7:0] dout;
 wire mem_rd, mem_wr, ftch, t1;
 wire adl_mode, data_long, imm_long;
 wire [7:0] mbase;
 reg [7:0] mem [0:524287];
 wire [7:0] din = addr<524288 ? mem[addr] : 8'hff;
 y80_top dut(.clkc(clkc),.cpu_ce(cpu_ce),.resetb(resetb),.clearb(resetb),
 .wait_req(1'b0),.dma_req(1'b0),.int_req(1'b0),.nmi_req(1'b0),.io_data_in(8'hff),.ivec_data_in(8'hff),
 .mem_data_in(din),.mem_addr_out(addr),.mem_data_out(dout),.mem_rd(mem_rd),.mem_wr(mem_wr),
 .ftch_tran(ftch),.t1(t1),.adl_mode(adl_mode),.data_long(data_long),.imm_long(imm_long),.mbase(mbase));
 integer i, j, len, calls=0, cycles=0, passes=0, fails=0, ptr;
 reg [8*256-1:0] filename;
 reg [8*256-1:0] line;
 integer fd;
 initial begin
   if (!$value$plusargs("com=%s",filename)) $fatal(1,"Missing +com=...");
   for(i=0;i<524288;i=i+1) mem[i]=0;
   // Bootstrap: LD SP,F000; CALL 0100; HALT. BDOS stub: RET.
   // Jump over address 5 from reset.
   mem[0]=8'hc3; mem[1]=8'h20; mem[2]=0;
   mem[5]=8'hc9;
   mem['h20]=8'h31; mem['h21]=0; mem['h22]=8'hf0;
   mem['h23]=8'hcd; mem['h24]=0; mem['h25]=1; mem['h26]=8'h76;
   fd=$fopen(filename,"rb"); if(!fd) $fatal(1,"COM open failed");
   len=$fread(mem,fd,256,65536-256); $fclose(fd);
   $display("COM %0s %0d bytes",filename,len);
   #37 resetb=1;
 end
 always @(posedge clkc) if (resetb && cpu_ce) begin
   cycles=cycles+1;
   if (mem_wr) begin
     if(addr>=524288) $fatal(1,"Write outside simulated range %h",addr);
     mem[addr]=dout;
   end
   if (ftch && mem_rd && addr==5) begin
     if (dut.DATAPATH.bc_reg_out[7:0]!==9) $fatal(1,"Unexpected BDOS call");
     ptr=dut.DATAPATH.de_reg_out;
     line=0; j=0;
     while(mem[ptr]!=36 && j<200) begin
       line=(line<<8)|mem[ptr]; ptr=ptr+1; j=j+1;
     end
     $display("BDOS %0s",line);
     // Identify PASS / FAIL via space followed by four uppercase ASCII letters.
     for(j=dut.DATAPATH.de_reg_out;j<ptr-4;j=j+1) begin
       if({mem[j],mem[j+1],mem[j+2],mem[j+3],mem[j+4]}==40'h2050415353) passes=passes+1;
       if({mem[j],mem[j+1],mem[j+2],mem[j+3],mem[j+4]}==40'h204641494c) fails=fails+1;
     end
     calls=calls+1;
   end
   if(ftch && mem_rd && addr=='h26) begin
     if(passes!=1 || fails!=0 || calls!=2 || adl_mode!==0) $fatal(1,"FAIL: passes=%0d fails=%0d calls=%0d adl=%b",passes,fails,calls,adl_mode);
     $display("PASS: returned to Z80 caller, CE cycles=%0d",cycles);
     $finish;
   end
   if(cycles>4000000) $fatal(1,"Timeout at %h state %h",addr,dut.state_reg);
 end
 // v050e7 simulation-only monitor: MLT must not change the upper byte/flags.
 reg [23:0] mlt_before, mlt_expected;
 reg [7:0] mlt_flags;
 reg [1:0] mlt_pair;
 reg mlt_long;
 reg [15:0] mlt_product;
 function [23:0] mlt_reg_value(input [1:0] sel);
   begin
     case(sel)
       2'd0: mlt_reg_value=dut.DATAPATH.bc_long;
       2'd1: mlt_reg_value=dut.DATAPATH.de_long;
       2'd2: mlt_reg_value=dut.DATAPATH.hl_long;
       default: mlt_reg_value=mlt_long ? dut.DATAPATH.spl_reg : {8'h00,dut.DATAPATH.sp_reg};
     endcase
   end
 endfunction
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.state_reg==`sIF1B && dut.page_reg==`ED_PAGE &&
       !dut.wait_st && (dut.inst_reg==8'h4c || dut.inst_reg==8'h5c ||
                       (dut.inst_reg==8'h6c || dut.inst_reg==8'h7c))) begin
   if (dut.DATAPATH.mlt_operand !== dut.DATAPATH.alub_in)
     $fatal(1,"MLT operand differs from original B bus");
   mlt_pair=dut.inst_reg[5:4];
   mlt_long=data_long;
   mlt_before=mlt_reg_value(mlt_pair);
   mlt_product=mlt_before[15:8]*mlt_before[7:0];
   mlt_expected={mlt_before[23:16],mlt_product};
   mlt_flags=dut.DATAPATH.ff_reg_out;
   #1;
   if(mlt_reg_value(mlt_pair)!==mlt_expected ||
      dut.DATAPATH.ff_reg_out!==mlt_flags)
     $fatal(1,"MLT upper byte/product/flags mismatch");
 end
 // N11d1: the high phase bit must not survive the final WR1B.
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.DATAPATH.mix_push_phase[1] &&
       dut.state_reg != `sWR1A && dut.state_reg != `sWR1B)
   $fatal(1,"Mixed push phase not cleared");
 // v050e8: verify that a read-modify-write does not change the effective
 // address, including across a signed index displacement bank boundary.
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.DATAPATH.rmw_bank24) begin
   if(dut.DATAPATH.addr_reg_in!==addr)
     $fatal(1,"ADL RMW address changed: read=%h write=%h",addr,dut.DATAPATH.addr_reg_in);
 end
 // Independent full-width signed-index address check at launch.
 reg [23:0] index_base, index_expected;
 reg signed [7:0] index_disp;
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.DATAPATH.indexed24) begin
   index_base=dut.page_reg[0] ? dut.DATAPATH.iy_long : dut.DATAPATH.ix_long;
   index_disp=dut.DATAPATH.addb_in[7:0];
   index_expected=index_base+{{16{index_disp[7]}},index_disp};
   if(dut.DATAPATH.addr_reg_in!==index_expected)
     $fatal(1,"ADL indexed address mismatch");
 end
 // Check both active register bank and the full DE/HL value after EX.
 reg [23:0] ex_de_before, ex_hl_before;
 reg [7:0] ex_flags_before;
 always @(posedge clkc) if(resetb && cpu_ce &&
       dut.DATAPATH.upper_ex_dehl) begin
   ex_de_before=dut.DATAPATH.de_long;
   ex_hl_before=dut.DATAPATH.hl_long;
   ex_flags_before=dut.DATAPATH.ff_reg_out;
   #1;
   if(dut.DATAPATH.de_long!==ex_hl_before ||
      dut.DATAPATH.hl_long!==ex_de_before ||
      dut.DATAPATH.ff_reg_out!==ex_flags_before)
     $fatal(1,"24-bit EX DE,HL or flag preservation mismatch");
 end
 // v050e9: check the full-width address independently of the split bank
 // equations, and check SPS isolation, byte order, and final SPL at commit.
 reg [23:0] stack_expected_addr, stack_before_sp, stack_before_pair;
 reg [23:0] stack_expected_sp, stack_expected_pair, stack_mem_ptr;
 reg [15:0] stack_before_sps;
 reg [2:0] stack_pair_sel;
 reg [1:0] stack_kind;
 reg stack_monitor=0;
 integer stack_i;
 function [23:0] stack_pair_value(input [2:0] sel);
   begin
     case(sel)
       3'd0: stack_pair_value=dut.DATAPATH.bc_long;
       3'd1: stack_pair_value=dut.DATAPATH.de_long;
       3'd2: stack_pair_value=dut.DATAPATH.hl_long;
       3'd3: stack_pair_value=dut.DATAPATH.ix_long;
       3'd4: stack_pair_value=dut.DATAPATH.iy_long;
       default: stack_pair_value={8'h00,dut.DATAPATH.af_reg_out};
     endcase
   end
 endfunction
 always @(posedge clkc) if(resetb && cpu_ce) begin
   if(dut.DATAPATH.stack_addr24 && dut.DATAPATH.stack_use_long && !dut.mix_ret_restart) begin
     if(dut.DATAPATH.stack_push_addr)
       stack_expected_addr=dut.DATAPATH.spl_reg-24'd1;
     else if(dut.DATAPATH.stack_plus2_addr)
       stack_expected_addr=dut.DATAPATH.spl_reg+24'd2;
     else if(dut.DATAPATH.stack_plus1_addr)
       stack_expected_addr=dut.DATAPATH.spl_reg+24'd1;
     else stack_expected_addr=dut.DATAPATH.spl_reg;
     if(dut.DATAPATH.addr_reg_in!==stack_expected_addr)
       $fatal(1,"Stack address got=%h expected=%h",dut.DATAPATH.addr_reg_in,stack_expected_addr);
   end
   if((dut.state_reg==`sDEC1 || dut.state_reg==`sDEC2) &&
      !dut.DATAPATH.ctrl_push && !dut.DATAPATH.ctrl_ret && !dut.DATAPATH.pea24 &&
      (dut.DATAPATH.stack_push || dut.DATAPATH.stack_pop || dut.DATAPATH.stack_ex)) begin
     stack_monitor=1;
     stack_before_sp=dut.DATAPATH.spl_reg;
     stack_before_sps=dut.DATAPATH.sp_reg;
     stack_pair_sel=dut.DATAPATH.abs_rr_dest;
     stack_before_pair=stack_pair_value(stack_pair_sel);
     stack_kind=dut.DATAPATH.stack_push ? 1 : dut.DATAPATH.stack_pop ? 2 : 3;
     stack_expected_sp=stack_kind==1 ? stack_before_sp-24'd3 :
                       stack_kind==2 ? stack_before_sp+24'd3 : stack_before_sp;
     stack_mem_ptr=stack_kind==1 ? stack_expected_sp : stack_before_sp;
     if(stack_kind!=1 && stack_mem_ptr<=24'd524285)
       stack_expected_pair={stack_pair_sel==6 ? 8'h00 : mem[stack_mem_ptr+2],
                            mem[stack_mem_ptr+1],mem[stack_mem_ptr]};
   end
   if(stack_monitor && dut.state_reg==`sIF1B) begin
     #1;
     if(dut.DATAPATH.spl_reg!==stack_expected_sp ||
        dut.DATAPATH.sp_reg!==stack_before_sps)
       $fatal(1,"SPS/SPL isolation or final pointer mismatch");
     if(stack_mem_ptr<=24'd524285) begin
       if(stack_kind!=1 && stack_pair_value(stack_pair_sel)!==stack_expected_pair)
         $fatal(1,"POP/EX stack pair mismatch");
       if(stack_kind!=2)
         for(stack_i=0;stack_i<3;stack_i=stack_i+1)
           if(mem[stack_mem_ptr+stack_i]!==stack_before_pair[8*stack_i +: 8])
             $fatal(1,"PUSH/EX stack memory byte mismatch");
     end
     stack_monitor=0;
   end
 end
 // v050e9a: every selected SP step must match independent full-width
 // arithmetic, not just the final pointer of a multi-byte instruction.
 reg [23:0] step_expected_spl;
 reg [15:0] step_expected_sps;
 always @(posedge clkc) if(resetb && cpu_ce && dut.DATAPATH.ld_sp &&
       dut.DATAPATH.aluop_reg==`ALUOP_ADD &&
       dut.DATAPATH.alub_reg[`AB_SP] &&
       (dut.DATAPATH.alua_reg==`ALUA_M1 || dut.DATAPATH.alua_reg==`ALUA_ONE)) begin
   step_expected_spl=dut.DATAPATH.spl_reg;
   step_expected_sps=dut.DATAPATH.sp_reg;
   if(dut.DATAPATH.stack_use_long)
     step_expected_spl=step_expected_spl+
         (dut.DATAPATH.alua_reg==`ALUA_M1 ? 24'hffffff : 24'd1);
   else
     step_expected_sps=step_expected_sps+
         (dut.DATAPATH.alua_reg==`ALUA_M1 ? 16'hffff : 16'd1);
   #1;
   if(dut.DATAPATH.spl_reg!==step_expected_spl ||
      dut.DATAPATH.sp_reg!==step_expected_sps)
     $fatal(1,"INC/DEC active SP changed incorrectly (SPL=%h SPS=%h expected %h %h)",
            dut.DATAPATH.spl_reg,dut.DATAPATH.sp_reg,step_expected_spl,step_expected_sps);
 end
 // v050e10: independently check taken control transfers at commit.
 reg [23:0] ctl_frame_sp, ctl_return_pc, ctl_target_pc, ctl_expected_pc;
 reg [15:0] ctl_sps;
 reg ctl_push_active=0, ctl_ret_active=0;
 integer ci;
 always @(posedge clkc) if(resetb && cpu_ce) begin
   if(dut.DATAPATH.ctrl_call && dut.jp_extra) begin
     ctl_sps=dut.DATAPATH.sp_reg;
     ctl_frame_sp=dut.DATAPATH.spl_reg;
     #1;
     if(dut.DATAPATH.sp_reg!==ctl_sps || dut.DATAPATH.spl_reg!==ctl_frame_sp)
       $fatal(1,"CALL immediate fetch altered stack");
   end
   if(dut.DATAPATH.ctrl_push && !dut.DATAPATH.mixed_push && dut.state_reg==`sWR1A &&
      !dut.DATAPATH.stack_third) begin
     ctl_push_active=1;
     // WR1A starts after the first decrement, before the upper-byte write.
     ctl_frame_sp=dut.DATAPATH.spl_reg-24'd2;
     ctl_return_pc=dut.DATAPATH.pc_reg;
     ctl_sps=dut.DATAPATH.sp_reg;
     ctl_target_pc=dut.DATAPATH.ctrl_rst ?
                   {16'h0000,2'b00,dut.DATAPATH.inst_reg[5:3],3'b000} :
                   {dut.DATAPATH.jp_upper,dut.DATAPATH.din1_reg,dut.DATAPATH.din0_reg};
   end
   if(ctl_push_active && dut.state_reg==`sWR2B) begin
     #1;
     if(dut.DATAPATH.spl_reg!==ctl_frame_sp || dut.DATAPATH.sp_reg!==ctl_sps ||
        dut.DATAPATH.pc_reg!==ctl_target_pc || addr!==ctl_target_pc)
       $fatal(1,"CALL/RST commit stack/PC/target address mismatch");
     if(ctl_frame_sp<=24'd524285)
       for(ci=0;ci<3;ci=ci+1)
         if(mem[ctl_frame_sp+ci]!==ctl_return_pc[ci*8+:8])
           $fatal(1,"CALL/RST return-byte order mismatch");
     ctl_push_active=0;
   end
   if(dut.DATAPATH.ctrl_ret && !dut.DATAPATH.mixed_ret && dut.state_reg==`sRD1A) begin
     ctl_ret_active=1;
     ctl_frame_sp=dut.DATAPATH.spl_reg;
     ctl_sps=dut.DATAPATH.sp_reg;
     ctl_target_pc={mem[ctl_frame_sp+2],mem[ctl_frame_sp+1],mem[ctl_frame_sp]};
   end
   if(ctl_ret_active && dut.state_reg==`sPCA) begin
     #1;
     if(dut.DATAPATH.spl_reg!==(ctl_frame_sp+24'd3) ||
        dut.DATAPATH.sp_reg!==ctl_sps || dut.DATAPATH.pc_reg!==ctl_target_pc)
       $fatal(1,"RET commit stack/PC mismatch");
     ctl_ret_active=0;
   end
   if(dut.DATAPATH.ctrl_rel && dut.state_reg==`sPCA) begin
     ctl_expected_pc=dut.DATAPATH.pc_reg;
     if(dut.DATAPATH.ld_pc)
       ctl_expected_pc=ctl_expected_pc+
           {{16{dut.DATAPATH.din0_reg[7]}},dut.DATAPATH.din0_reg};
     #1;
     if(dut.DATAPATH.pc_reg!==ctl_expected_pc)
       $fatal(1,"JR/DJNZ 24-bit PC mismatch");
   end
 end
 // v050e11: independent full-width block address/writeback/flag monitor.
 reg [23:0] blk_bc_exp, blk_de_exp, blk_hl_exp, blk_addr_exp, blk_pc_exp;
 reg blk_last_exp, blk_check_step, blk_check_count, blk_check_pc;
 reg blk_compare_check, blk_z_exp, blk_pv_exp, blk_c_exp;
 always @(posedge clkc) if(resetb && cpu_ce && dut.DATAPATH.block24) begin
   blk_bc_exp=dut.DATAPATH.bc_long;
   blk_de_exp=dut.DATAPATH.de_long;
   blk_hl_exp=dut.DATAPATH.hl_long;
   blk_last_exp=(blk_bc_exp==24'd1);
   blk_check_step=dut.DATAPATH.block_step_wr;
   blk_check_count=dut.DATAPATH.block_count_cycle && dut.DATAPATH.ld_tflg;
   blk_check_pc=dut.DATAPATH.block_pc_target && dut.DATAPATH.ld_pc;
   blk_compare_check=(dut.state_reg==`sBLK1 && !dut.wait_st &&
                      dut.DATAPATH.inst_reg[0]);
   blk_pv_exp=dut.DATAPATH.ff_reg_out[2];
   blk_c_exp=dut.DATAPATH.ff_reg_out[0];
   blk_z_exp=(dut.DATAPATH.aa_reg_out==dut.DATAPATH.din0_reg);
   if(dut.DATAPATH.block_addr24) begin
     blk_addr_exp=dut.DATAPATH.alub_reg[`AB_HL] ? blk_hl_exp : blk_de_exp;
     if(dut.DATAPATH.aluop_reg==`ALUOP_ADD)
       blk_addr_exp=blk_addr_exp+(dut.DATAPATH.inst_reg[3]?24'hffffff:24'd1);
     if(dut.DATAPATH.addr_reg_in!==blk_addr_exp)
       $fatal(1,"Block 24-bit memory address got=%h expected=%h",dut.DATAPATH.addr_reg_in,blk_addr_exp);
   end
   if(dut.DATAPATH.block_bc_wr) blk_bc_exp=blk_bc_exp-24'd1;
   if(dut.DATAPATH.block_de_wr)
     blk_de_exp=blk_de_exp+(dut.DATAPATH.inst_reg[3]?24'hffffff:24'd1);
   if(dut.DATAPATH.block_hl_wr)
     blk_hl_exp=blk_hl_exp+(dut.DATAPATH.inst_reg[3]?24'hffffff:24'd1);
   if(blk_check_pc) begin
     blk_pc_exp=dut.DATAPATH.pc_reg-(dut.DATAPATH.tflg_reg?24'd0:(dut.DATAPATH.prefix_valid?24'd3:24'd2));
     if (!adl_mode) blk_pc_exp[23:16]=mbase;
     if(dut.DATAPATH.addr_reg_in!==blk_pc_exp)
       $fatal(1,"Block repeat PC fetch address mismatch");
   end
   #1;
   if(blk_check_step &&
      {dut.DATAPATH.bc_long,dut.DATAPATH.de_long,dut.DATAPATH.hl_long}!==
      {blk_bc_exp,blk_de_exp,blk_hl_exp})
     $fatal(1,"Block BC/DE/HL writeback mismatch");
   if(blk_check_count &&
      (dut.DATAPATH.tflg_reg!==blk_last_exp ||
       dut.DATAPATH.ff_reg_out[2]!==!blk_last_exp))
     $fatal(1,"Block 24-bit count/PV mismatch");
   if(blk_compare_check &&
      (dut.DATAPATH.ff_reg_out[6]!==blk_z_exp ||
       dut.DATAPATH.ff_reg_out[2]!==blk_pv_exp ||
       dut.DATAPATH.ff_reg_out[0]!==blk_c_exp ||
       dut.DATAPATH.tflg_reg!==(blk_z_exp || !blk_pv_exp)))
     $fatal(1,"Block compare flags/termination mismatch");
   if(blk_check_pc && dut.DATAPATH.pc_reg!==blk_pc_exp)
     $fatal(1,"Block repeat PC bank mismatch");
 end
 // v050e12: full-width independent monitors.
 function [23:0] idx_disp24(input [23:0] pair, input [7:0] d);
   idx_disp24 = pair + {{16{d[7]}},d};
 endfunction
 reg [23:0] lea_exp, pea_exp, pea_sp, ind_base, ind_exp;
 reg [2:0] lea_sel, ind_sel;
 reg [7:0] lea_flags, pea_flags, ind_flags;
 reg [15:0] pea_sps;
 reg pea_active=0, ind_active=0, ind_read=0;
 always @(posedge clkc) if(resetb && cpu_ce && dut.DATAPATH.lea_wr) begin
   // Independent expected destination from the instruction, not the DUT's
   // shared lower/upper write-select bus.
   lea_sel=(dut.inst_reg[6] || dut.inst_reg[5:4]==2'b11) ?
           (dut.inst_reg[0] ? 3'd4 : 3'd3) : {1'b0,dut.inst_reg[5:4]};
   lea_exp=idx_disp24(dut.DATAPATH.alua_reg[`AA_IY] ?
         dut.DATAPATH.iy_long : dut.DATAPATH.ix_long, dut.DATAPATH.din0_reg);
   lea_flags=dut.DATAPATH.ff_reg_out;
   #1;
   if(stack_pair_value(lea_sel)!==lea_exp || dut.DATAPATH.ff_reg_out!==lea_flags)
     $fatal(1,"LEA 24-bit result/flags mismatch");
 end
 always @(posedge clkc) if(resetb && cpu_ce) begin
   if(dut.DATAPATH.pea24 && dut.state_reg==`sWR1A &&
      !dut.DATAPATH.stack_third && !dut.DATAPATH.wait_st) begin
     pea_active=1;
     pea_exp=idx_disp24(dut.DATAPATH.inst_reg==8'h66 ?
         dut.DATAPATH.iy_long : dut.DATAPATH.ix_long,dut.DATAPATH.din0_reg);
     pea_sp=dut.DATAPATH.spl_reg-24'd2;
     pea_sps=dut.DATAPATH.sp_reg;
     pea_flags=dut.DATAPATH.ff_reg_out;
   end
   if(pea_active && dut.state_reg==`sIF1B) begin
     #1;
     if(dut.DATAPATH.spl_reg!==pea_sp || dut.DATAPATH.sp_reg!==pea_sps ||
        dut.DATAPATH.ff_reg_out!==pea_flags)
       $fatal(1,"PEA stack pointer/flags mismatch");
     if(pea_sp<=24'd524285 &&
        {mem[pea_sp+2],mem[pea_sp+1],mem[pea_sp]}!==pea_exp)
       $fatal(1,"PEA 24-bit stack contents mismatch");
     pea_active=0;
   end
 end
 always @(posedge clkc) if(resetb && cpu_ce && dut.DATAPATH.ind_rr_opcode) begin
   if(dut.DATAPATH.ind_rr_first && dut.DATAPATH.ld_ctrl) begin
     ind_active=1;
     ind_base=dut.DATAPATH.ind_rr_index ?
        idx_disp24(dut.DATAPATH.page_reg==`FD_PAGE ?
          dut.DATAPATH.iy_long : dut.DATAPATH.ix_long,dut.DATAPATH.din0_reg) :
        dut.DATAPATH.hl_long;
     ind_sel=dut.DATAPATH.ind_rr_dest;
     ind_read=dut.DATAPATH.ind_rr_read;
     ind_flags=dut.DATAPATH.ff_reg_out;
     if(ind_read && ind_base<=24'd524285)
       ind_exp={mem[ind_base+2],mem[ind_base+1],mem[ind_base]};
     else ind_exp=stack_pair_value(ind_sel);
     if(dut.DATAPATH.addr_reg_in!==ind_base)
       $fatal(1,"Indirect LD first address mismatch");
   end
   if(ind_active && dut.DATAPATH.ind_rr_second && dut.DATAPATH.ld_ctrl &&
      dut.DATAPATH.addr_reg_in!==(ind_base+24'd1))
     $fatal(1,"Indirect LD second address mismatch");
   if(ind_active && dut.DATAPATH.abs_rr_loop && dut.DATAPATH.ld_ctrl &&
      dut.DATAPATH.addr_reg_in!==(ind_base+24'd2))
     $fatal(1,"Indirect LD third address mismatch");
   if(ind_active && dut.state_reg==`sIF1B) begin
     #1;
     if(dut.DATAPATH.ff_reg_out!==ind_flags)
       $fatal(1,"Indirect LD changed flags");
     if(ind_base<=24'd524285) begin
       if(ind_read && stack_pair_value(ind_sel)!==ind_exp)
         $fatal(1,"Indirect LD register contents mismatch");
       if(!ind_read && {mem[ind_base+2],mem[ind_base+1],mem[ind_base]}!==ind_exp)
         $fatal(1,"Indirect LD memory contents mismatch");
     end
     ind_active=0;
   end
 end
 // v050e12c: compare the shared write selector with the old e12b
 // destination equation at each enabled CPU edge. This is independent
 // of the new wr_addr pair selection and compares inactive lanes too.
 reg [2:0] e12b_dst;
 reg [4:0] e12b_ce;
 always @(posedge clkc) if (resetb && cpu_ce) begin
   e12b_ce=5'b00000;
   e12b_dst=3'd7;
   if (dut.DATAPATH.lea_wr)
     e12b_dst=(dut.inst_reg[6] || dut.inst_reg[5:4]==2'b11) ?
              (dut.inst_reg[0] ? 3'd4 : 3'd3) : {1'b0,dut.inst_reg[5:4]};
   else if (dut.DATAPATH.block_step_wr)
     e12b_dst=(dut.DATAPATH.block_bc_wr || dut.DATAPATH.io_count_cycle) ? 3'd0 :
              (dut.DATAPATH.block_de_wr || dut.DATAPATH.io_block_de_wr) ? 3'd1 : 3'd2;
   else if (dut.DATAPATH.upper_mem_wr || dut.DATAPATH.stack_pop_upper_wr ||
            dut.DATAPATH.stack_ex_upper_wr)
     e12b_dst=dut.DATAPATH.abs_rr_dest;
   else if (dut.DATAPATH.upper_imm_wr || dut.DATAPATH.upper_step_valid ||
            dut.DATAPATH.rr_math_wr)
     e12b_dst=dut.DATAPATH.imm_sp_opcode ? 3'd5 :
              dut.page_reg==`DD_PAGE ? 3'd3 :
              dut.page_reg==`FD_PAGE ? 3'd4 :
              dut.DATAPATH.rr_math_wr ? 3'd2 : {1'b0,dut.inst_reg[5:4]};
   if (e12b_dst<5) e12b_ce=5'b00001 << e12b_dst;
   if (dut.DATAPATH.upper_dest_ce!==e12b_ce)
     $fatal(1,"Shared upper/low write selector mismatch");
 end

 // Compare new shared arithmetic with the pre-e12d upper step equation.
 // Block addresses and register writes are checked independently.
 reg e12c_dec, e12c_wrap;
 reg [7:0] e12c_step_expected;
 reg [8:0] e12c_math_expected;
 reg [7:0] e12c_math_a;
 always @(posedge clkc) if (resetb && cpu_ce) begin
   e12c_dec=dut.inst_reg[3] || (dut.DATAPATH.block24 && dut.DATAPATH.alub_reg[`AB_BC]);
   e12c_wrap=dut.DATAPATH.block_addr_class ?
       (dut.DATAPATH.aluop_reg==`ALUOP_ADD && dut.DATAPATH.block_wrap) :
       (dut.DATAPATH.carry16 ^ dut.inst_reg[3]);
   e12c_step_expected=dut.DATAPATH.rr_step_upper+
       (e12c_wrap ? (e12c_dec ? 8'hff : 8'h01) : 8'h00);
   if (!dut.DATAPATH.io_word24 && (dut.DATAPATH.upper_step_valid || dut.DATAPATH.block_step_wr) &&
        dut.DATAPATH.upper_arith_data!==e12c_step_expected)
      $fatal(1,"Shared INC/DEC upper write data mismatch");
   if (dut.DATAPATH.block_addr24 &&
       dut.DATAPATH.addr_bank_result!==e12c_step_expected)
      $fatal(1,"Shared block address bank mismatch");
   if (dut.DATAPATH.rr_math_wr) begin
     e12c_math_a=({8{dut.DATAPATH.alua_reg[`AA_HL]}} & dut.DATAPATH.hl_long[23:16]) |
                 ({8{dut.DATAPATH.alua_reg[`AA_IX]}} & dut.DATAPATH.ixu_reg) |
                 ({8{dut.DATAPATH.alua_reg[`AA_IY]}} & dut.DATAPATH.iyu_reg);
     e12c_math_expected={1'b0, e12c_math_a}+
         {1'b0, (dut.DATAPATH.rr_step_upper ^ {8{dut.DATAPATH.rr_math_sub}})}+
         (dut.DATAPATH.carry16 ^ dut.DATAPATH.rr_math_sub);
     if (dut.DATAPATH.alua_reg[`AA_M1] || dut.DATAPATH.rr_math_result!==e12c_math_expected)
        $fatal(1,"Shared ADD/ADC/SBC upper result mismatch");
   end
 end
 // N4a: verify fetch predecode follows the architectural instruction
 // through all prefix fetches, reset, WAIT and CE-hold cycles.
 always @(posedge clkc) if(resetb) begin
   if (dut.DATAPATH.opcode_pair !== {
       (4'b0001 << dut.DATAPATH.inst_reg[7:6]),
       (4'b0001 << dut.DATAPATH.inst_reg[5:4]),
       (4'b0001 << dut.DATAPATH.inst_reg[3:2]),
       (4'b0001 << dut.DATAPATH.inst_reg[1:0])})
     $fatal(1,"N4a opcode predecode mismatch");
   if (dut.DATAPATH.opcode_prefix !== {
       (dut.DATAPATH.inst_reg == 8'hfd),
       (dut.DATAPATH.inst_reg == 8'hed),
       (dut.DATAPATH.inst_reg == 8'hdd),
       (dut.DATAPATH.inst_reg == 8'hcb)})
     $fatal(1,"N4b prefix predecode mismatch");
 end
 // N3c: compare upper output to the N3b external mux, not merely the alias.
 always @(posedge clkc) if(resetb && cpu_ce) begin
   if (dut.DATAPATH.data_bus24[23:16] !==
       (({8{dut.DATAPATH.upper_src_arith}} & dut.DATAPATH.adder_full[23:16]) |
        ({8{dut.DATAPATH.upper_src_lea}} & dut.DATAPATH.addr_bank_result) |
        ({8{dut.DATAPATH.upper_src_ex}} & dut.DATAPATH.stack_ex_upper) |
        ({8{dut.DATAPATH.upper_src_mem}} & dut.DATAPATH.data_in)) ||
       dut.DATAPATH.de_write_data24 !== {dut.DATAPATH.upper_de_data,dut.DATAPATH.de_reg_in} ||
       dut.DATAPATH.hl_write_data24 !== {dut.DATAPATH.upper_hl_data,dut.DATAPATH.data_bus})
     $fatal(1,"N3c writeback mismatch");
 end
 always @(posedge clkc) if (resetb && cpu_ce && $test$plusargs("ixtrace")) begin
   if (dut.DATAPATH.indexed24 && !dut.page_reg[0])
     $display("IX launch IX=%h disp=%h EA=%h",
              dut.DATAPATH.ix_long, dut.DATAPATH.addb_in[7:0], dut.DATAPATH.addr_reg_in);
   if (dut.DATAPATH.rmw_bank24 && dut.page_reg == `DDCB_PG)
     $display("IX CB RMW read_addr=%h write_addr=%h", addr, dut.DATAPATH.addr_reg_in);
 end
 `ifdef NATIVE_N5_MONITOR
 // Compare actual RTL combinational bank/address results against
 // independent N4b arithmetic at each active CPU clock.
 reg [23:0] n5_pc_plus1;
 reg [7:0] n5_rel_adjust;
 reg [7:0] n5_block_bank;
 reg [15:0] n5_third_addr;
 always @(posedge clkc) if (resetb && cpu_ce) begin
   n5_pc_plus1=dut.DATAPATH.pc_reg+24'd1;
   if ({dut.DATAPATH.pc_seq_bank,dut.DATAPATH.pc_inc_low}!==n5_pc_plus1)
     $fatal(1,"N5 PC +1 mismatch");
   n5_rel_adjust=dut.DATAPATH.pc_reg[23:16]+
                 (dut.DATAPATH.din0_reg[7]?8'hff:8'h01);
   if (dut.DATAPATH.pc_rel_adjusted!==n5_rel_adjust)
     $fatal(1,"N5 relative bank adjustment mismatch");
   n5_block_bank=dut.DATAPATH.block_pc_rewind ?
        dut.DATAPATH.restart_pc[23:16] : dut.DATAPATH.pc_reg[23:16];
   if (dut.DATAPATH.block_pc_bank!==n5_block_bank)
     $fatal(1,"N5 block bank adjustment mismatch");
   if (dut.DATAPATH.abs_rr_loop || dut.DATAPATH.stack_plus2_addr) begin
     n5_third_addr=dut.DATAPATH.abs_rr_loop ?
                    dut.DATAPATH.rr_xfer_base_low+16'd2 :
                    dut.DATAPATH.spl_reg[15:0]+16'd2;
     if (dut.DATAPATH.addr_reg_in[15:0]!==n5_third_addr)
       $fatal(1,"N5 shared +2 mismatch");
   end
 end
 `endif
 `ifdef NATIVE_N9_MONITOR
 // Derived page flags must track the encoded page on every physical edge,
 // including CPU-CE stalls, independent of opcode and ADL state.
 always @(negedge clkc) if (resetb) begin
   if ({dut.DATAPATH.page_is_main, dut.DATAPATH.page_is_ed,
        dut.DATAPATH.page_is_dd, dut.DATAPATH.page_is_fd,
        dut.DATAPATH.page_is_cb, dut.DATAPATH.page_is_intr, dut.DATAPATH.page_is_index,
        dut.DATAPATH.page_is_indexcb} !==
       {(dut.page_reg == `MAIN_PG), (dut.page_reg == `ED_PAGE),
        (dut.page_reg == `DD_PAGE), (dut.page_reg == `FD_PAGE),
        (dut.page_reg == `CB_PAGE),
        ((dut.page_reg == `DD_PAGE) || (dut.page_reg == `FD_PAGE)),
        ((dut.page_reg == `DDCB_PG) || (dut.page_reg == `FDCB_PG))})
     $fatal(1,"N9 page decode lost synchronization");
 end
 `endif
 `ifdef NATIVE_N7C_MONITOR
 // Independent N7b2a equations evaluated against the live DUT.
 wire n7c_old_page = dut.page_reg == `MAIN_PG ||
                      dut.page_reg == `DD_PAGE || dut.page_reg == `FD_PAGE;
 wire n7c_old_push = dut.DATAPATH.ctrl_irq || dut.DATAPATH.pea24 ||
     (dut.data_long && n7c_old_page &&
      (dut.DATAPATH.ctrl_push || (dut.page_reg == `MAIN_PG ?
       dut.DATAPATH.op_push_main : dut.DATAPATH.op_push_index)));
 wire n7c_old_pop = dut.DATAPATH.ctrl_iret || (dut.data_long && n7c_old_page &&
     (dut.DATAPATH.ctrl_ret || (dut.page_reg == `MAIN_PG ?
      dut.DATAPATH.op_pop_main : dut.DATAPATH.op_pop_index)));
 wire n7c_old_ex = dut.data_long && n7c_old_page && dut.DATAPATH.op_ex_sp;
 wire n7c_old_loop = !dut.DATAPATH.stack_third &&
     ((n7c_old_push && dut.state_reg == `sWR1B) ||
      ((n7c_old_pop || n7c_old_ex) && dut.state_reg == `sRD2B) ||
      (n7c_old_ex && dut.state_reg == `sWR2B));
 wire [7:0] n7c_old_pc_bank = dut.DATAPATH.pc_rel_wrap ?
     dut.DATAPATH.pc_rel_adjusted : dut.DATAPATH.pc_reg[23:16];
 wire [7:0] n7c_old_stack_bank =
     (dut.DATAPATH.stack_push_addr && dut.DATAPATH.spl_low_wrap_dec) ?
       dut.DATAPATH.spl_dec_bank :
     ((dut.DATAPATH.stack_plus1_addr && dut.DATAPATH.spl_low_wrap_inc) ||
      (dut.DATAPATH.stack_plus2_addr && (&dut.DATAPATH.spl_reg[15:1]))) ?
       dut.DATAPATH.spl_inc_bank : dut.DATAPATH.spl_reg[23:16];
 always @(posedge clkc) if (resetb && cpu_ce) begin
   if ({dut.DATAPATH.stack_push,dut.DATAPATH.stack_pop,dut.DATAPATH.stack_ex,
        dut.DATAPATH.stack_loop} !== {n7c_old_push,n7c_old_pop,n7c_old_ex,n7c_old_loop})
     $fatal(1,"N7c stack decode mismatch");
   if (dut.DATAPATH.pc_rel_bank !== n7c_old_pc_bank)
     $fatal(1,"N7c PC relative bank mismatch");
   if (dut.DATAPATH.stack_addr_bank !== n7c_old_stack_bank)
     $fatal(1,"N7c stack address bank mismatch");
 end
 `endif
 `ifdef NATIVE_N6_MONITOR
 // Compare the new boundary detector with the actual N5 ALU carry
 // in every enabled cycle. The old selector conditions are retained.
 wire pc_carry_n5 = dut.DATAPATH.carry16 &&
                    (dut.DATAPATH.alua_reg == `ALUA_ONE) &&
                    (dut.DATAPATH.alub_reg == `ALUB_PC) &&
                    (dut.DATAPATH.aluop_reg == `ALUOP_ADD);
 always @(posedge clkc) if (resetb && cpu_ce)
   if (dut.DATAPATH.pc_inc_carry !== pc_carry_n5)
     $fatal(1,"N6 PC carry mismatch: PC=%h old=%b new=%b",
            dut.DATAPATH.pc_reg, pc_carry_n5, dut.DATAPATH.pc_inc_carry);
 `endif
 `ifdef NATIVE_N7B_MONITOR
 // Independent reference for the unchanged N6 low address mux ports.
 wire [15:0] n7_a_old =
    ({16{dut.DATAPATH.alua_reg[`AA_ONE]}} & 16'h0001) |
    ({16{dut.DATAPATH.alua_reg[`AA_M1]}} & 16'hffff) |
    ({16{dut.DATAPATH.alua_reg[`AA_M2]}} & 16'hfffe) |
    ({16{dut.DATAPATH.alua_reg[`AA_IX]}} & dut.DATAPATH.ix_reg) |
    ({16{dut.DATAPATH.alua_reg[`AA_IY]}} & dut.DATAPATH.iy_reg) |
    ({16{dut.DATAPATH.alua_reg[`AA_INT]}} & dut.DATAPATH.int_addr) |
    ({16{dut.DATAPATH.alua_reg[`AA_RST]}} & {8'h00,dut.DATAPATH.rst_addr});
 wire [15:0] n7_b_old =
    ({16{dut.DATAPATH.alub_reg[`AB_BC]}} & dut.DATAPATH.bc_reg_out) |
    ({16{dut.DATAPATH.alub_reg[`AB_DE]}} & dut.DATAPATH.de_reg_out) |
    ({16{dut.DATAPATH.alub_reg[`AB_HL]}} & dut.DATAPATH.hl_reg_out) |
    ({16{dut.DATAPATH.alub_reg[`AB_IX]}} & dut.DATAPATH.ix_reg) |
    ({16{dut.DATAPATH.alub_reg[`AB_IY]}} & dut.DATAPATH.iy_reg) |
    ({16{dut.DATAPATH.alub_reg[`AB_SP]}} & dut.DATAPATH.sp_active) |
    ({16{dut.DATAPATH.alub_reg[`AB_DIN]}} & {dut.DATAPATH.din1_reg,dut.DATAPATH.din0_reg}) |
    ({16{dut.DATAPATH.alub_reg[`AB_IO]}} & {dut.DATAPATH.af_reg_out[15:8],dut.DATAPATH.din0_reg}) |
    ({16{dut.DATAPATH.alub_reg[`AB_TMP]}} & dut.DATAPATH.tmp_reg) |
    ({16{dut.DATAPATH.alub_reg[`AB_ADR]}} & dut.DATAPATH.pc_reg[15:0]);
 wire [16:0] n7_disp_old = {1'b0,n7_a_old} +
                 {1'b0,{8{n7_b_old[7]}},n7_b_old[7:0]};
 wire [7:0] n7_index_upper_old = dut.DATAPATH.alua_reg[`AA_IY] ?
                 dut.DATAPATH.iy_long[23:16] : dut.DATAPATH.ix_long[23:16];
 wire [7:0] n7_index_old = n7_index_upper_old +
      ((n7_disp_old[16]^n7_b_old[7]) ?
       (n7_b_old[7]?8'hff:8'h01):8'h00);
 wire [7:0] n7_block_old = dut.DATAPATH.rr_step_upper +
       ((dut.DATAPATH.aluop_reg==`ALUOP_ADD && dut.DATAPATH.block_wrap) ?
        (dut.DATAPATH.alua_reg[`AA_M1]?8'hff:8'h01):8'h00);
 // Compare the complete bank mux with the two distinct N7 results.
 wire [14:0] n7b_take = dut.DATAPATH.bank_take;
 wire [7:0] n7b_addr_upper_old =
       ({8{n7b_take[14]}} & dut.DATAPATH.block_pc_bank) |
       ({8{n7b_take[13]}} & n7_block_old) |
       ({8{(n7b_take[12] && dut.DATAPATH.ind_rr_index) || n7b_take[1]}} & n7_index_old) |
       ({8{(n7b_take[12] && !dut.DATAPATH.ind_rr_index) || n7b_take[4]}} & dut.DATAPATH.hl_long[23:16]) |
       ({8{n7b_take[11] || n7b_take[10]}} & dut.DATAPATH.rr_xfer_bank) |
       ({8{n7b_take[9]}} & dut.DATAPATH.stack_addr_bank) |
       ({8{n7b_take[8]}} & dut.DATAPATH.ctrl_target_bank) |
       ({8{n7b_take[7]}} & dut.DATAPATH.ctrl_indirect_bank) |
       ({8{n7b_take[6]}} & dut.DATAPATH.pc_reg[23:16]) |
       ({8{n7b_take[5]}} & dut.DATAPATH.jp_upper) |
       ({8{n7b_take[3]}} & dut.DATAPATH.bc_long[23:16]) |
       ({8{n7b_take[2]}} & dut.DATAPATH.de_long[23:16]) |
       ({8{n7b_take[0]}} & dut.DATAPATH.mem_addr_bank) |
       ({8{!(|dut.DATAPATH.bank_req)}} & dut.DATAPATH.mbase);
 reg [15:0] n7_alu_old;
 always @(posedge clkc) if (resetb && cpu_ce) begin
   case(dut.DATAPATH.aluop_reg)
     `ALUOP_ADS: n7_alu_old=n7_disp_old[15:0];
     `ALUOP_ADD,`ALUOP_BADD: n7_alu_old=n7_a_old+n7_b_old;
     `ALUOP_APAS: n7_alu_old=n7_a_old;
     default: n7_alu_old=n7_b_old;
   endcase
   if (dut.DATAPATH.adda_in!==n7_a_old ||
       dut.DATAPATH.addb_in!==n7_b_old ||
       dut.DATAPATH.adda_out!==n7_alu_old ||
       dut.DATAPATH.addr_bank_result!==
             (dut.DATAPATH.block_addr_class ? n7_block_old : n7_index_old) ||
       dut.DATAPATH.addr_upper!==n7b_addr_upper_old)
     $fatal(1,"N7b legacy Address ALU / shared bank mismatch PC=%h",dut.DATAPATH.pc_reg);
   if ((n7b_take[13] && !dut.DATAPATH.block_addr_class) ||
       (dut.DATAPATH.block_addr_class &&
        ((n7b_take[12] && dut.DATAPATH.ind_rr_index) || n7b_take[1] ||
         dut.DATAPATH.upper_src_lea || dut.DATAPATH.pea24)))
     $fatal(1,"N7b incompatible shared bank consumers PC=%h",dut.DATAPATH.pc_reg);
 end
 `endif
 `ifdef NATIVE_N7B1_MONITOR
 // N7b reference equations; this checks the actual RTL combiner outputs
 // before each enabled edge, including cycles that do not consume them.
 wire [7:0] n7b1_pc_old =
      dut.DATAPATH.block_pc_target ? dut.DATAPATH.block_pc_bank :
      dut.DATAPATH.ctrl_target ? dut.DATAPATH.ctrl_target_bank :
      (dut.DATAPATH.ctrl_ret && dut.state_reg == `sPCA) ? dut.DATAPATH.stack_ex_upper :
      (dut.DATAPATH.ctrl_indirect && dut.state_reg == `sPCO) ? dut.DATAPATH.ctrl_indirect_bank :
      (dut.DATAPATH.ctrl_rel && dut.state_reg == `sPCA) ? dut.DATAPATH.pc_rel_bank :
      adl_mode ? ((dut.DATAPATH.pc_inc_carry && dut.state_reg != `sPCA) ?
           dut.DATAPATH.pc_inc_bank : dut.DATAPATH.pc_reg[23:16]) : mbase;
 wire [23:0] n7b1_addr_alu_old =
      (dut.DATAPATH.addr_add || dut.DATAPATH.addr_signed) ? dut.DATAPATH.addr_sum :
      (dut.DATAPATH.aluop_reg == `ALUOP_APAS) ? dut.DATAPATH.adda_full : dut.DATAPATH.addb_full;
 wire [7:0] n7b1_addr_bank_old =
      dut.DATAPATH.addr_bank_native ? dut.DATAPATH.addr_sum[23:16] :
      (dut.DATAPATH.addr_bank_wrap ? dut.DATAPATH.addr_bank_adjusted : dut.DATAPATH.addr_bank_base);
 wire [23:0] n7b1_addr_launch_old =
      dut.DATAPATH.abs_rr_loop ? {dut.DATAPATH.rr_xfer_bank, dut.DATAPATH.addr_plus2} :
      dut.DATAPATH.stack_plus2_addr ? {dut.DATAPATH.stack_addr_bank, dut.DATAPATH.addr_plus2} :
      (dut.DATAPATH.stack_pop && dut.DATAPATH.stack_loop) ?
        {dut.DATAPATH.stack_addr_bank, dut.DATAPATH.adda_out} :
        {dut.DATAPATH.addr_upper,
         (dut.DATAPATH.addr_alu8 | dut.DATAPATH.addr_alu | dut.DATAPATH.addr_hl |
          dut.DATAPATH.addr_pc | dut.DATAPATH.addr_sp)};
 always @(posedge clkc) if (resetb && cpu_ce) begin
   if (!$isunknown(n7b1_pc_old) && dut.DATAPATH.pc_bank_write !== n7b1_pc_old)
     $fatal(1,"N7b1 PC bank select mismatch");
   if (!$isunknown(n7b1_addr_alu_old) && dut.DATAPATH.addr_alu_full !== n7b1_addr_alu_old)
     $fatal(1,"N7b1 address ALU select mismatch");
   if (!$isunknown(n7b1_addr_bank_old) && dut.DATAPATH.addr_bank_result !== n7b1_addr_bank_old)
     $fatal(1,"N7b1 address bank select mismatch");
   if (!$isunknown(n7b1_addr_launch_old) && dut.DATAPATH.addr_reg_in !== n7b1_addr_launch_old)
     $fatal(1,"N7b1 address launch mux mismatch");
 end
 `endif
 `ifdef NATIVE_N7B2_MONITOR
 // Check the new actual combinational outputs against N7b1 equations.
 // Do not require a consuming write pulse; check every CPU enabled edge.
 wire [1:0] n7b2_unit = dut.DATAPATH.ALUOUT.unit_sel;
 wire [15:0] n7b2_alu_old =
     n7b2_unit == 2'b01 ? dut.DATAPATH.ALUOUT.adder_out[15:0] :
     n7b2_unit == 2'b10 ? {8'h00,dut.DATAPATH.ALUOUT.shft_out} :
     n7b2_unit == 2'b11 ? dut.DATAPATH.ALUOUT.mult_out :
                          dut.DATAPATH.ALUOUT.logic_out;
 wire n7b2_c_old =
     n7b2_unit == 2'b01 ? dut.DATAPATH.ALUOUT.adder_c :
     n7b2_unit[1] ? dut.DATAPATH.ALUOUT.shft_c : dut.DATAPATH.ALUOUT.logic_c;
 wire n7b2_hc_old =
     n7b2_unit == 2'b01 ? dut.DATAPATH.ALUOUT.adder_hc :
     n7b2_unit[1] ? 1'b0 : dut.DATAPATH.ALUOUT.logic_hc;
 wire [7:0] n7b2_inst = dut.DATAPATH.inst_reg;
 wire [2:0] n7b2_ind_old = n7b2_inst[5:4] != 2'b11 ? {1'b0,n7b2_inst[5:4]} :
     ((dut.DATAPATH.ind_rr_index ?
       (dut.DATAPATH.page_reg[0] ^ (n7b2_inst == 8'h31 || n7b2_inst == 8'h3e)) :
       !n7b2_inst[0]) ? 3'd4 : 3'd3);
 wire [2:0] n7b2_dest_old =
     dut.DATAPATH.ind_rr_opcode ? n7b2_ind_old :
     dut.DATAPATH.page_reg == `DD_PAGE ? 3'd3 :
     dut.DATAPATH.page_reg == `FD_PAGE ? 3'd4 :
     (dut.DATAPATH.abs_sp_opcode || (dut.DATAPATH.imm_sp_opcode && dut.DATAPATH.ld_imm24)) ? 3'd5 :
     dut.DATAPATH.stack_af ? 3'd6 :
     (dut.DATAPATH.page_reg == `ED_PAGE || dut.DATAPATH.stack_push ||
      dut.DATAPATH.stack_pop || dut.DATAPATH.ld_imm24) ? {1'b0,n7b2_inst[5:4]} : 3'd2;
 wire [5:0] n7b2_transfer_old = 6'b000001 << n7b2_dest_old;
 wire [7:0] n7b2_mem_old =
     (dut.DATAPATH.pea24 && !dut.DATAPATH.stack_third && dut.state_reg == `sWR1A) ?
       dut.DATAPATH.addr_bank_result :
     ((dut.DATAPATH.ctrl_push || dut.DATAPATH.ctrl_irq) && !dut.DATAPATH.stack_third && dut.state_reg == `sWR1A) ?
       dut.DATAPATH.pc_reg[23:16] :
     ((dut.DATAPATH.abs_rr_third && dut.state_reg == `sWR2A) ||
      (dut.DATAPATH.stack_push && !dut.DATAPATH.stack_third && dut.state_reg == `sWR1A) ||
      (dut.DATAPATH.stack_ex && dut.DATAPATH.stack_third && dut.state_reg == `sWR2A)) ?
       dut.DATAPATH.abs_rr_store_upper :
     (dut.DATAPATH.do_ctl[0] ? dut.DATAPATH.data_bus[15:8] : dut.DATAPATH.data_bus[7:0]);
 always @(posedge clkc) if (resetb && cpu_ce) begin
   if (!$isunknown({n7b2_unit,n7b2_alu_old}) &&
       dut.DATAPATH.ALUOUT.alu_result !== n7b2_alu_old)
     $fatal(1,"N7b2 ALU result mismatch");
   if (!$isunknown({n7b2_unit,n7b2_c_old}) &&
       dut.DATAPATH.ALUOUT.cry_nxt !== n7b2_c_old)
     $fatal(1,"N7b2 ALU carry mismatch");
   if (!$isunknown({n7b2_unit,n7b2_hc_old}) &&
       dut.DATAPATH.ALUOUT.hcar_nxt !== n7b2_hc_old)
     $fatal(1,"N7b2 ALU half carry mismatch");
   if (!$isunknown(n7b2_transfer_old) &&
       dut.DATAPATH.rr_transfer_sel !== n7b2_transfer_old)
     $fatal(1,"N7b2 one-hot transfer mismatch");
   if (!$isunknown(n7b2_mem_old) &&
       dut.DATAPATH.dout_mem_data !== n7b2_mem_old)
     $fatal(1,"N7b2 memory write data mismatch");
 end
 `endif

 `ifdef NATIVE_N10A_MONITOR
 // Independent native I/O register/termination checks using explicit
 // opcode classes and the legacy low-word write enables.
 reg [23:0] n10a_hl,n10a_bc,n10a_de,n10a_pc,n10a_addr;
 reg n10a_word,n10a_count,n10a_check_pc,n10a_check_mem;
 reg [23:0] n10a_delta;
 always @(posedge clkc) if(resetb && cpu_ce) begin
   if (dut.DATAPATH.io_block24) begin
     n10a_hl=dut.DATAPATH.hl_long;
     n10a_bc=dut.DATAPATH.bc_long;
     n10a_de=dut.DATAPATH.de_long;
     n10a_word=(dut.inst_reg==8'h94 || dut.inst_reg==8'h9c ||
                dut.inst_reg==8'hb4 || dut.inst_reg==8'hbc ||
                dut.inst_reg==8'hc2 || dut.inst_reg==8'hca ||
                dut.inst_reg==8'hc3 || dut.inst_reg==8'hcb);
     n10a_delta=dut.inst_reg[3]?24'hffffff:24'd1;
     n10a_count=n10a_word && !dut.wait_st &&
          (dut.state_reg==`sRD1A || dut.state_reg==`sRD2A);
     if(n10a_count) n10a_bc=n10a_bc-24'd1;
     if(dut.DATAPATH.ld_regf &&
        dut.DATAPATH.wr_addr[`WR_HH] && dut.DATAPATH.wr_addr[`WR_LL])
       n10a_hl=n10a_hl+n10a_delta;
     if(n10a_word && dut.DATAPATH.ld_regf &&
        dut.DATAPATH.wr_addr[`WR_DD] && dut.DATAPATH.wr_addr[`WR_EE])
       n10a_de=n10a_de+n10a_delta;
     n10a_check_mem=dut.tran_sel[`TT_MEM] && !dut.wait_st;
     if(n10a_check_mem) begin
       n10a_addr=dut.DATAPATH.hl_long;
       if (dut.DATAPATH.addsel_reg[`AD_ALU] && dut.DATAPATH.aluop_reg==`ALUOP_ADD)
         n10a_addr=n10a_addr+n10a_delta;
       if(dut.DATAPATH.addr_reg_in!==n10a_addr)
         $fatal(1,"N10a I/O block memory address mismatch");
     end
     n10a_check_pc=adl_mode && (dut.inst_reg[4] || n10a_word) &&
                   dut.state_reg==`sPCO && dut.DATAPATH.ld_pc;
     n10a_pc=dut.DATAPATH.pc_reg-(dut.DATAPATH.tflg_reg ? 24'd0 :
                                   (dut.DATAPATH.prefix_valid ? 24'd3 : 24'd2));
     #1;
     if(dut.DATAPATH.hl_long!==n10a_hl ||
        dut.DATAPATH.bc_long[23:16]!==n10a_bc[23:16] ||
        dut.DATAPATH.de_long!==n10a_de)
       $fatal(1,"N10a I/O block pair mismatch");
     if(n10a_count && (dut.DATAPATH.bc_long!==n10a_bc ||
                      dut.DATAPATH.tflg_reg!==(n10a_bc==0) ||
                      dut.DATAPATH.ff_reg_out[6]!==(n10a_bc==0)))
       $fatal(1,"N10a full BC count/flags mismatch");
     if(n10a_check_pc && dut.DATAPATH.pc_reg!==n10a_pc)
       $fatal(1,"N10a repeat PC mismatch");
   end
   if(data_long && dut.page_reg==`ED_PAGE && dut.inst_reg==8'h34 &&
       dut.state_reg==`sADR2 && dut.DATAPATH.addr_reg_in!==dut.DATAPATH.hl_long)
      $fatal(1,"N10a TST (HL) address mismatch");
 end
 `endif
 `ifdef NATIVE_N10B_MONITOR
 reg [23:0] n10b_start, n10b_expected;
 reg n10b_captured, n10b_restart, n10b_pc_check;
 always @(posedge clkc) begin
   if (!resetb) begin
     n10b_start=24'h000000;
     n10b_captured=1'b0;
   end else if (cpu_ce) begin
     // Check the saved value BEFORE the current accepted fetch updates it.
     if (n10b_captured && dut.DATAPATH.restart_pc!==n10b_start)
       $fatal(1,"N10b saved first-fetch PC mismatch");
     n10b_restart=dut.state_reg==`sPCO &&
         dut.DATAPATH.block_repeat && !dut.DATAPATH.tflg_reg;
     if(dut.DATAPATH.block_pc_rewind!==n10b_restart)
       $fatal(1,"N10b registered restart select mismatch");
     n10b_pc_check=n10b_restart && dut.DATAPATH.ld_pc;
     if(n10b_pc_check) begin
       n10b_expected=dut.DATAPATH.pc_reg-
                    (dut.DATAPATH.prefix_valid?24'd3:24'd2);
       if(!adl_mode) n10b_expected[23:16]=mbase;
       if(!n10b_captured || n10b_start!==n10b_expected ||
          dut.DATAPATH.addr_reg_in!==n10b_expected)
          $fatal(1,"N10b interrupted repeat restart address mismatch");
     end
     if(dut.state_reg==`sIF1B && dut.ld_ctrl &&
        ftch && dut.mem_tran && !dut.DATAPATH.prefix_pending) begin
       n10b_start=addr;
       n10b_captured=1'b1;
     end
     #1;
     if(n10b_pc_check && dut.DATAPATH.pc_reg!==n10b_expected)
        $fatal(1,"N10b interrupted repeat PC write mismatch");
   end
 end
 `endif
endmodule
