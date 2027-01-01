/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** processor top level                                               Rev 0.0  06/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module y80_top (madl_mode, prefix_valid, data_long, imm_long, adl_mode, mbase, cpu_ce, ftch_tran, dma_ack, halt_tran, iack_tran, io_addr_out, io_data_out, io_read, io_strobe,
                io_tran, ivec_rd, mem_addr_out, mem_data_out, mem_rd, mem_tran, mem_wr,
                reti_tran, t1, clearb, clkc, dma_req, int_req, io_data_in, ivec_data_in,
                mem_data_in, nmi_req, resetb, wait_req);

  output adl_mode;
  output madl_mode, prefix_valid, data_long, imm_long;
  output [7:0] mbase;
  output ftch_tran;
  input cpu_ce;
  input         clearb;        /* master (test) reset                                      */
  input         clkc;          /* main cpu clock                                           */
  input         dma_req;       /* dma request                                              */
  input         int_req;       /* interrupt request                                        */
  input         nmi_req;       /* nmi request                                              */
  input         resetb;        /* internal (user) reset                                    */
  input         wait_req;      /* wait request                                             */
  input   [7:0] io_data_in;    /* i/o input data bus                                       */
  input   [7:0] ivec_data_in;  /* interrupt vector bus                                     */
  input   [7:0] mem_data_in;   /* memory input bus                                         */
  output        dma_ack;       /* dma acknowledge                                          */
  output        halt_tran;     /* halt transaction                                         */
  output        iack_tran;     /* interrupt acknowledge transaction                        */
  output        io_read;       /* i/o read enable                                          */
  output        io_tran;       /* i/o transaction                                          */
  output        io_strobe;     /* i/o data strobe                                          */
  output        ivec_rd;       /* interrupt vector enable                                  */
  output        mem_rd;        /* memory read enable                                       */
  output        mem_tran;      /* memory transaction                                       */
  output        mem_wr;        /* memory write enable                                      */
  output        reti_tran;     /* return from interrupt transaction                        */
  output        t1;            /* first clock of transaction                               */
  output  [7:0] io_data_out;   /* i/o output data bus                                      */
  output  [7:0] mem_data_out;  /* memory output data bus                                   */
  output [15:0] io_addr_out;   /* i/o address bus                                          */
  output [23:0] mem_addr_out;  /* memory address bus                                       */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire          burst_done;                                /* burst/mlt done               */
  wire          cflg_en;                                   /* carry flag control           */
  wire          carry_bit;                                 /* carry flag                   */
  wire          dma_ack;                                   /* dma acknowledge              */
  wire          dmar_reg;                                  /* latched dma request          */
  wire          ex_af_pls;                                 /* exchange af,af'              */
  wire          ex_bank_pls;                               /* exchange register bank       */
  wire          ex_dehl_inst;                              /* exchange de,hl               */
  wire          ftch_tran;                                 /* inst fetch transaction       */
  wire          halt_nxt, halt_tran;                       /* halt transaction             */
  wire          iack_tran;                                 /* int ack transaction          */
  wire          if_frst;                                   /* first clock if ifetch        */
  wire          inta_frst;                                 /* first clock of intack        */
  wire          intr_reg;                                  /* latched interrupt request    */
  wire          io_read;                                   /* i/o read enable              */
  wire          io_tran;                                   /* i/o transaction              */
  wire          io_strobe;                                 /* i/o data strobe              */
  wire          ivec_rd;                                   /* interrupt vector enable      */
  wire          ld_ctrl;                                   /* load control register        */
  wire          ld_dmaa;                                   /* load dma request             */
  wire          ld_inst;                                   /* load instruction register    */
  wire          ld_inta;                                   /* sample latched int           */
  wire          ld_page;                                   /* load page register           */
  wire          ld_wait;                                   /* sample wait input            */
  wire          mem_rd;                                    /* memory read enable           */
  wire          mem_tran;                                  /* memory transaction           */
  wire          mem_wr;                                    /* memory write enable          */
  wire          output_inh;                                /* disable cpu outputs          */
  wire          par_bit;                                   /* parity flag                  */
  wire          rd_brst;                                   /* burst read                   */
  wire          rd_frst;                                   /* first clock of read          */
  wire          rd_nxt;                                    /* read trans next              */
  wire          reti_nxt, reti_nxt_raw, reti_tran;                       /* reti transaction             */
  wire          rreg_en, rreg_en_raw;                                   /* update refresh register      */
  wire          sflg_en;                                   /* sign flag control            */
  wire          sign_bit;                                  /* sign flag                    */
  wire          tflg_reg;                                  /* temporary flag               */
  wire          t1;                                        /* first clock of transaction   */
  wire          vector_int;                                /* int vector enable            */
  wire          wait_st;                                   /* wait state identifier        */
  wire          wr_brst;                                   /* burst write                  */
  wire          wr_frst;                                   /* first clock of write         */
  wire          xhlt_reg;                                  /* halt exit                    */
  wire          zero_bit;                                  /* zero flag                    */
  wire          zflg_en;                                   /* zero flag control            */
  wire    [3:0] page_sel;                                  /* inst decode page control     */
  wire    [3:0] page_reg;                                  /* instruction decode "page"    */
  wire    [7:0] inst_reg;                                  /* instruction register         */
  wire    [1:0] opcode_class;                              /* N13a raw opcode classes */
  wire   [15:0] opcode_pair;                               /* N4a raw opcode predecode     */
  wire    [3:0] opcode_prefix;                             /* N4b raw prefix type          */
  wire    [7:0] data_in;                                   /* read data bus                */
  wire    [7:0] dout_io_reg, dout_mem_reg;                 /* write data bus               */
  wire   [23:0] addr_reg_in;                               /* processor logical address    */
  wire    [7:0] io_data_out;                               /* i/o output data bus          */
  wire    [7:0] mem_data_out;                              /* memory output data bus       */
  wire   [15:0] io_addr_out;                               /* i/o address bus              */
  wire   [23:0] mem_addr_out;                              /* memory address bus           */
  wire  [`ADCTL_IDX:0] add_sel;                            /* address output mux control   */
  wire   [`ALUA_IDX:0] alua_sel;                           /* alu input a mux control      */
  wire   [`ALUB_IDX:0] alub_sel;                           /* alu input b mux control      */
  wire  [`ALUOP_IDX:0] aluop_sel;                          /* alu operation control        */
  wire     [`DI_IDX:0] di_ctl;                             /* data input control           */
  wire     [`DO_IDX:0] do_ctl;                             /* data output control          */
  wire   [`HFLG_IDX:0] hflg_ctl;                           /* half-carry flag control      */
  wire    [`IEF_IDX:0] ief_ctl;                            /* interrupt enable control     */
  wire    [`IMD_IDX:0] imd_ctl;                            /* interrupt mode control       */
  wire   [`NFLG_IDX:0] nflg_ctl;                           /* negate flag control          */
  wire  [`PCCTL_IDX:0] pc_sel;                             /* pc source control            */
  wire   [`PFLG_IDX:0] pflg_ctl;                           /* parity/overflow flag control */
  wire jp_third, prefix_pending;
  // N12b: the IF1B following a width prefix is still part of the
  // current instruction, not an interrupt/DMA acceptance boundary.
  // Keep the raw request registers in DATAPATH; mask their use by
  // all three bus/state consumers until the following opcode is read.
  // prefix_pending is set on accepted width DEC1 and cleared in IF1B.
  wire boundary_dmar = dmar_reg && !prefix_pending;
  wire boundary_intr = intr_reg && !prefix_pending;
  wire abs_rr_loop, abs_rr_opcode, stack_loop, ctrl_im2, im2_vec_loop, mix_ret_head;
  wire rd_nxt_raw;
  assign rd_nxt = ((abs_rr_loop || stack_loop || im2_vec_loop) && state_reg == `sRD2B) ? 1'b1 : rd_nxt_raw;
  // Shared, already predecoded instruction classes from DATAPATH.
  wire ctrl_call, ctrl_rst, ctrl_irq, imm3_kind, width_opcode;
  wire width_dec = state_reg == `sDEC1 && width_opcode;
  wire jp_extra = state_reg == `sOF2B && !jp_third && imm3_kind;
  wire [`STATE_IDX:0] state_nxt_raw;
  wire [`PCCTL_IDX:0] pc_sel_raw, pc_sel_ctl;
  wire [`TTYPE_IDX:0] tran_sel_raw;
  wire [`ADCTL_IDX:0] add_sel_raw;
  wire [`ALUA_IDX:0] alua_sel_raw;
  wire [`ALUOP_IDX:0] aluop_sel_raw;
  wire [`IEF_IDX:0] ief_ctl_raw;
  wire  [`STATE_IDX:0] state_nxt, state_reg;               /* machine state                */
  wire  [`TTYPE_IDX:0] tran_sel;                           /* transaction type             */
  // N11b native IM2: push PC first (as with IM1), then read the
  // vector. After the middle byte repeat RD2A/B, then run PCA/PCO
  // to assemble and fetch the full ISR PC. No new state encoding.
  wire im2_accept = (adl_mode || madl_mode) && vector_int && state_reg == `sINTA;
  wire im2_push_start = ctrl_im2 && state_reg == `sINTB;
  wire im2_push_end = ctrl_im2 && state_reg == `sWR2B;
  wire im2_vec_end = ctrl_im2 && state_reg == `sRD2B && !im2_vec_loop;
  wire im2_prepare_pc = ctrl_im2 && state_reg == `sPCA;
  wire im2_commit_pc = ctrl_im2 && state_reg == `sPCO;
  wire mix_ret_restart = mix_ret_head && !imm_long;
  // IM0 bus byte is available during INTB. Valid RST/CALL uses
  // the MAIN decode and existing operand/stack cycles; all others
  // drop the acknowledge and fetch the untouched interrupted PC.
  wire im0_int;
  wire im0_ack = im0_int && state_reg == `sINTB;
  wire im0_call = data_in == 8'hcd;
  wire im0_rst = (data_in & 8'hc7) == 8'hc7;
  wire im0_dispatch = im0_ack && (im0_call || im0_rst);
  wire im0_fetch = im0_ack && !im0_rst; // CALL operand or invalid-op NOP next opcode
  wire im0_pc_prepare = im0_int && state_reg == `sINTA;
  assign state_nxt = im0_ack ? (im0_dispatch ? `sDEC1 : `sIF1A) :
                     im2_push_start ? `sWR1A :
                     im2_push_end ? `sADR1 :
                     im2_vec_loop ? `sRD2A :
                     im2_vec_end ? `sPCA :
                     mix_ret_head ? (mix_ret_restart ? `sADR2 : `sRD1A) :
                     jp_extra ? `sOF2A :
                     stack_loop ? ((state_reg == `sWR1B) ? `sWR1A :
                                   (state_reg == `sRD2B) ? `sRD2A : `sWR2A) :
                     abs_rr_loop ? ((state_reg == `sRD2B) ? `sRD2A : `sWR2A) :
                     state_nxt_raw;
  // Do not resample pending IRQ/NMI during native vector reads.
  // A new NMI is still held by the existing input latch.
  assign pc_sel_raw = im2_commit_pc ? `PC_LD :
                      (mix_ret_head || im2_push_end || (ctrl_im2 &&
                       (state_reg == `sRD1B || state_reg == `sRD2B))) ?
                      `PC_NUL : pc_sel_ctl;
  assign reti_nxt = reti_nxt_raw && !stack_loop;
  assign rreg_en = rreg_en_raw || im0_ack;
  assign pc_sel = width_dec ? `PC_LD : (abs_rr_loop || stack_loop || im2_vec_loop) ? `PC_NUL : pc_sel_raw;
  // N14: retain the Y80 one-hot transaction encoding.  Decode the
  // overrides in parallel, retaining the priority of the old mux chain
  // even if requests overlap.  A stop selects TRAN_RSTVAL (all zeroes).
  wire tran_im2_mem = im2_push_start || im2_vec_loop;
  wire tran_hi_addr = im0_ack || tran_im2_mem || im2_push_end;
  wire tran_stop = im2_vec_end || mix_ret_restart;
  wire tran_repeat = abs_rr_loop || stack_loop;
  wire tran_lo_addr = jp_extra || tran_repeat;
  wire tran_allow_lo = !(tran_hi_addr || tran_stop);
  wire tran_take_im2_mem = !im0_ack && tran_im2_mem;
  wire tran_take_im2_idle = !(im0_ack || tran_im2_mem) && im2_push_end;
  wire tran_take_jp = tran_allow_lo && jp_extra;
  wire tran_take_repeat = tran_allow_lo && !jp_extra && tran_repeat;
  wire tran_take_raw = tran_allow_lo && !tran_lo_addr;

  wire tran_force_if = (im0_ack && im0_fetch) || tran_take_jp;
  wire tran_force_idle = (im0_ack && !im0_fetch) || tran_take_im2_idle;
  wire tran_force_mem = tran_take_im2_mem || tran_take_repeat;
  assign tran_sel = ({6{tran_take_raw}} & tran_sel_raw) |
                    ({6{tran_force_if}} & `TRAN_IF) |
                    ({6{tran_force_idle}} & `TRAN_IDL) |
                    ({6{tran_force_mem}} & `TRAN_MEM);

  // Every nonzero override updates the memory address (IF, MEM, IDL).
  // The raw decode also updates it on interrupt acknowledge and stack.
  // Derive the address load in parallel, bypassing tran_sel's priority
  // logic and output reduction.  A higher-priority IM0/IM2 address
  // transaction wins over stop; stop suppresses lower overrides/raw.
  wire tran_raw_mem_addr = tran_sel_raw[`TT_IAK] ||
                           tran_sel_raw[`TT_IDL] ||
                           tran_sel_raw[`TT_IF] ||
                           tran_sel_raw[`TT_MEM] ||
                           tran_sel_raw[`TT_STK];
  wire ld_mem_addr = tran_hi_addr ||
                     (!tran_stop && (tran_lo_addr || tran_raw_mem_addr));
  // CALL's original OF2A prepares SP-1 for the first stack write.
  // For the second immediate byte, prepare PC instead; only the
  // repeated OF2A may prepare SP-1 (taken CALL) or PC (not taken).
  assign add_sel = im0_pc_prepare ? `ADD_PC :
                   (im2_accept || im2_prepare_pc) ? `ADD_ALU :
                   mix_ret_restart ? `ADD_SP :
                   (jp_extra || (ctrl_call && imm_long && !jp_third &&
                                 state_reg == `sOF2A)) ? `ADD_PC : add_sel_raw;
  wire   [`TFLG_IDX:0] tflg_ctl;                           /* temp flag control            */
  wire   [`WREG_IDX:0] wr_addr, wr_addr_raw;
  wire   [`ALUB_IDX:0] alub_sel_raw;
  assign wr_addr = im0_ack ? `WREG_NUL :
                   im2_push_start ? `WREG_SP :
                   (im2_vec_loop || im2_vec_end || (jp_extra && ctrl_call)) ?
                   `WREG_NUL : wr_addr_raw;
  assign alua_sel = im0_ack ? `ALUA_ONE :
                    im2_prepare_pc ? `ALUA_INT : alua_sel_raw;
  assign aluop_sel = im0_ack ? `ALUOP_ADD :
                     im2_prepare_pc ? `ALUOP_APAS : aluop_sel_raw;
  assign ief_ctl = (im0_ack || im2_push_start) ? `IEF_0 : ief_ctl_raw;
  assign alub_sel = im0_ack ? `ALUB_PC :
                    (stack_loop && state_reg == `sWR1B &&
                     (ctrl_call || ctrl_rst || ctrl_irq)) ? `ALUB_PCH : alub_sel_raw;

  /*****************************************************************************************/
  /*                                                                                       */
  /* interface module                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  extint   EXTINT   ( .data_in(data_in), .dma_ack(dma_ack), .ftch_tran(ftch_tran),
                      .halt_tran(halt_tran), .iack_tran(iack_tran),
                      .io_addr_out(io_addr_out), .io_data_out(io_data_out),
                      .io_read(io_read), .io_strobe(io_strobe), .io_tran(io_tran),
                      .ivec_rd(ivec_rd), .mem_addr_out(mem_addr_out),
                      .mem_data_out(mem_data_out), .mem_rd(mem_rd), .mem_tran(mem_tran),
                      .mem_wr(mem_wr), .reti_tran(reti_tran), .t1(t1),
                      .addr_reg_in(addr_reg_in), .clkc(clkc), .cpu_ce(cpu_ce), .dmar_reg(boundary_dmar),
                      .dout_io_reg(dout_io_reg), .dout_mem_reg(dout_mem_reg),
                      .halt_nxt(halt_nxt), .if_frst(if_frst), .inta_frst(inta_frst),
                      .io_data_in(io_data_in), .ivec_data_in(ivec_data_in),
                      .ld_dmaa(ld_dmaa), .ld_wait(ld_wait), .mem_data_in(mem_data_in),
                      .output_inh(output_inh), .rd_frst(rd_frst), .rd_nxt(rd_nxt),
                      .resetb(resetb), .reti_nxt(reti_nxt), .tran_sel(tran_sel),
                      .ld_mem_addr(ld_mem_addr),
                      .wr_frst(wr_frst) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* state machine module                                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  machine  MACHINE  ( .ld_ctrl(ld_ctrl), .state_reg(state_reg), .wait_st(wait_st),
                      .clkc(clkc), .cpu_ce(cpu_ce), .dmar_reg(boundary_dmar), .intr_reg(boundary_intr),
                      .ld_inta(ld_inta), .ld_wait(ld_wait), .resetb(resetb),
                      .state_nxt(state_nxt), .wait_req(wait_req) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* control module                                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  control CONTROL   ( .opcode_class(opcode_class), .opcode_prefix(opcode_prefix), .opcode_pair(opcode_pair), .add_sel(add_sel_raw), .alua_sel(alua_sel_raw), .alub_sel(alub_sel_raw),
                      .aluop_sel(aluop_sel_raw), .cflg_en(cflg_en), .di_ctl(di_ctl),
                      .do_ctl(do_ctl), .ex_af_pls(ex_af_pls), .ex_bank_pls(ex_bank_pls),
                      .ex_dehl_inst(ex_dehl_inst), .halt_nxt(halt_nxt), .hflg_ctl(hflg_ctl),
                      .ief_ctl(ief_ctl_raw), .if_frst(if_frst), .inta_frst(inta_frst),
                      .imd_ctl(imd_ctl), .ld_dmaa(ld_dmaa), .ld_inst(ld_inst),
                      .ld_inta(ld_inta), .ld_page(ld_page), .ld_wait(ld_wait),
                      .nflg_ctl(nflg_ctl), .output_inh(output_inh), .page_sel(page_sel),
                      .pc_sel(pc_sel_ctl), .pflg_ctl(pflg_ctl), .rd_frst(rd_frst),
                      .rd_nxt(rd_nxt_raw), .reti_nxt(reti_nxt_raw), .rreg_en(rreg_en_raw), .sflg_en(sflg_en),
                      .state_nxt(state_nxt_raw), .tflg_ctl(tflg_ctl), .tran_sel(tran_sel_raw),
                      .wr_addr(wr_addr_raw), .wr_frst(wr_frst), .zflg_en(zflg_en),
                      .carry_bit(carry_bit), .dmar_reg(boundary_dmar), .inst_reg(inst_reg),
                      .intr_reg(boundary_intr), .page_reg(page_reg), .par_bit(par_bit),
                      .sign_bit(sign_bit), .state_reg(state_reg), .tflg_reg(tflg_reg),
                      .vector_int(vector_int), .xhlt_reg(xhlt_reg), .zero_bit(zero_bit),
                      .int_req(int_req) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* data path module                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  datapath DATAPATH ( .im0_int(im0_int), .mix_ret_head(mix_ret_head), .opcode_class(opcode_class), .opcode_prefix(opcode_prefix), .opcode_pair(opcode_pair), .ctrl_call(ctrl_call), .ctrl_rst(ctrl_rst), .ctrl_irq(ctrl_irq), .ctrl_im2(ctrl_im2), .im2_vec_loop(im2_vec_loop),
                      .imm3_kind(imm3_kind), .width_opcode(width_opcode),
                      .pc_sel_raw(pc_sel_raw), .width_dec(width_dec), .stack_loop(stack_loop), .mem_fetch_addr(mem_addr_out), .mem_fetch_valid(ftch_tran && mem_tran), .abs_rr_loop(abs_rr_loop), .abs_rr_opcode(abs_rr_opcode), .jp_third(jp_third), .prefix_pending(prefix_pending), .madl_mode(madl_mode), .prefix_valid(prefix_valid),
                      .data_long(data_long), .imm_long(imm_long), .adl_mode(adl_mode), .mbase(mbase), .state_reg(state_reg), .addr_reg_in(addr_reg_in), .carry_bit(carry_bit), .dmar_reg(dmar_reg),
                      .dout_io_reg(dout_io_reg), .dout_mem_reg(dout_mem_reg),
                      .inst_reg(inst_reg), .intr_reg(intr_reg), .page_reg(page_reg),
                      .par_bit(par_bit), .sign_bit(sign_bit), .tflg_reg(tflg_reg),
                      .vector_int(vector_int), .xhlt_reg(xhlt_reg), .zero_bit(zero_bit),
                      .add_sel(add_sel), .alua_sel(alua_sel), .alub_sel(alub_sel),
                      .aluop_sel(aluop_sel), .clearb(clearb), .clkc(clkc), .cpu_ce(cpu_ce), .cflg_en(cflg_en),
                      .data_in(data_in), .di_ctl(di_ctl), .dma_req(dma_req), .do_ctl(do_ctl),
                      .ex_af_pls(ex_af_pls), .ex_bank_pls(ex_bank_pls),
                      .ex_dehl_inst(ex_dehl_inst), .hflg_ctl(hflg_ctl), .ief_ctl(ief_ctl),
                      .imd_ctl(imd_ctl), .int_req(int_req), .ivec_rd(ivec_rd),
                      .ld_ctrl(ld_ctrl), .ld_inst(ld_inst), .ld_page(ld_page),
                      .nflg_ctl(nflg_ctl), .nmi_req(nmi_req), .page_sel(page_sel),
                      .pc_sel(pc_sel), .pflg_ctl(pflg_ctl), .resetb(resetb), .rreg_en(rreg_en),
                      .sflg_en(sflg_en), .tflg_ctl(tflg_ctl), .wait_st(wait_st),
                      .wr_addr(wr_addr), .zflg_en(zflg_en) );

  endmodule








