/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** data path module                                                  Rev 0.0  05/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module datapath (im0_int, mix_ret_head, ctrl_call, ctrl_rst, ctrl_irq, ctrl_im2, im2_vec_loop, imm3_kind, width_opcode, pc_sel_raw, width_dec, stack_loop, mem_fetch_addr, mem_fetch_valid, abs_rr_loop, abs_rr_opcode, jp_third, prefix_pending, madl_mode, prefix_valid, data_long, imm_long, adl_mode, mbase, state_reg, cpu_ce, addr_reg_in, carry_bit, dmar_reg, dout_io_reg, dout_mem_reg, inst_reg,
                 intr_reg, page_reg, par_bit, sign_bit, tflg_reg, vector_int, xhlt_reg,
                 zero_bit, add_sel, alua_sel, alub_sel, aluop_sel, clearb, clkc, cflg_en,
                 data_in, di_ctl, dma_req, do_ctl, ex_af_pls, ex_bank_pls, ex_dehl_inst,
                 hflg_ctl, ief_ctl, imd_ctl, int_req, ivec_rd, ld_ctrl, ld_inst, ld_page,
                 nflg_ctl, nmi_req, page_sel, pc_sel, pflg_ctl, resetb, sflg_en, tflg_ctl,
                 wait_st, wr_addr, zflg_en, rreg_en, opcode_pair, opcode_prefix, opcode_class);

  input cpu_ce;
  input [23:0] mem_fetch_addr; /* actual latched external memory address */
  input        mem_fetch_valid; /* active memory instruction fetch */
  wire [7:0] mem_addr_bank = mem_fetch_addr[23:16]; /* existing operand bank */
  input         cflg_en;       /* carry flag control                                       */
  input         clearb;        /* master (testing) reset                                   */
  input         clkc;          /* main cpu clock                                           */
  input         dma_req;       /* dma request                                              */
  input         ex_af_pls;     /* exchange af,af'                                          */
  input         ex_bank_pls;   /* exchange register bank                                   */
  input         ex_dehl_inst;  /* exchange de,hl                                           */
  input         int_req;       /* interrupt request                                        */
  input         ivec_rd;       /* interrupt vector enable                                  */
  input         ld_ctrl;       /* load control register                                    */
  input         ld_inst;       /* load instruction register                                */
  input         ld_page;       /* load page register                                       */
  input         nmi_req;       /* nmi request                                              */
  input         resetb;        /* internal (user) reset                                    */
  input         rreg_en;       /* update R register                                        */
  input         sflg_en;       /* sign flag control                                        */
  input         wait_st;       /* wait state identifier                                    */
  input         zflg_en;       /* zero flag control                                        */
  input   [3:0] page_sel;      /* instruction decode "page" control                        */
  input   [7:0] data_in;       /* read data bus                                            */
  input  [`ADCTL_IDX:0] add_sel;     /* address output mux control                         */
  input   [`ALUA_IDX:0] alua_sel;    /* alu input a mux control                            */
  input   [`ALUB_IDX:0] alub_sel;    /* alu input b mux control                            */
  input  [`ALUOP_IDX:0] aluop_sel;   /* alu operation control                              */
  input     [`DI_IDX:0] di_ctl;      /* data input control                                 */
  input     [`DO_IDX:0] do_ctl;      /* data output control                                */
  input   [`HFLG_IDX:0] hflg_ctl;    /* half-carry flag control                            */
  input    [`IEF_IDX:0] ief_ctl;     /* interrupt enable control                           */
  input    [`IMD_IDX:0] imd_ctl;     /* interrupt mode control                             */
  input   [`NFLG_IDX:0] nflg_ctl;    /* negate flag control                                */
  input  [`PCCTL_IDX:0] pc_sel;      /* program counter source control                     */
  input  [`PCCTL_IDX:0] pc_sel_raw;  /* before extension-cycle overrides */
  input width_dec;
  input   [`PFLG_IDX:0] pflg_ctl;    /* parity/overflow flag control                       */
  input   [`TFLG_IDX:0] tflg_ctl;    /* temp flag control                                  */
  input   [`WREG_IDX:0] wr_addr;     /* register write address bus                         */
  output        carry_bit;     /* carry flag                                               */
  output        dmar_reg;      /* latched dma request                                      */
  output        intr_reg;      /* latched interrupt request                                */
  output        par_bit;       /* parity flag                                              */
  output        sign_bit;      /* sign flag                                                */
  output        tflg_reg;      /* temporary flag                                           */
  output        vector_int;    /* int vector enable                                        */
  output        xhlt_reg;      /* halt exit                                                */
  output        zero_bit;      /* zero flag                                                */
  output  [3:0] page_reg;      /* instruction decode "page"                                */
  output  [7:0] inst_reg;      /* instruction register                                     */
  output reg [1:0] opcode_class; // N13a raw opcode classes
  output reg [15:0] opcode_pair; // N4a: registered raw opcode pair decode
  output reg  [3:0] opcode_prefix; // N4b raw prefix recognition
  output  [7:0] dout_io_reg;   /* i/o write data bus                                       */
  output  [7:0] dout_mem_reg;  /* memory write data bus                                    */
  output reg adl_mode;
  output reg madl_mode;
  output reg prefix_valid;
  // N13c: effective widths, held in the former two prefix-width FFs.
  output reg data_long, imm_long;
  output reg prefix_pending;
  output reg jp_third;
  output abs_rr_loop, abs_rr_opcode, stack_loop;
  output ctrl_call, ctrl_rst, ctrl_irq, ctrl_im2, im2_vec_loop, imm3_kind, width_opcode;
  output mix_ret_head;
  output im0_int;
  reg abs_rr_third;
  reg [7:0] jp_upper;
  output reg [7:0] mbase;
  input [`STATE_IDX:0] state_reg;
  // N13c: share the exact persistent ADL update with the effective widths.
  wire adl_mode_write, adl_mode_value;
  // N12: persistent JP mode switch, including taken JP cc and JP (rr).
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      adl_mode <= 1'b0;
      mbase <= 8'h00;
    end else if (cpu_ce) begin
      if (adl_mode_write) adl_mode <= adl_mode_value;
      if (mb_write) mbase <= aa_reg_out;
    end
  end

  output [23:0] addr_reg_in;   /* processor address bus                                    */

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  wire         adder_c;                                    /* math carry                   */
  wire         carry16;                                    /* raw 16-bit ALU carry/borrow  */
  wire         carry24;                                    /* raw 24-bit ALU carry/borrow  */
  wire [23:0]  adder_full;                                 /* native 24-bit math result    */
  wire         adder_hc;                                   /* math half-carry              */
  wire         adder_ov;                                   /* math overflow result         */
  wire         alu_carry;                                  /* final carry                  */
  wire         alu_hcar;                                   /* final half-carry             */
  wire         alu_neg;                                    /* final negate                 */
  wire         alu_one;                                    /* final one                    */
  wire         alu_sign;                                   /* final sign                   */
  wire         alu_zero;                                   /* final zero                   */
  wire         bit7, bit6, bit5, bit4;                     /* bit decode                   */
  wire         bit3, bit2, bit1, bit0;
  wire         carry_bit;                                  /* carry flag                   */
  wire         carry_daa;                                  /* daa carry                    */
  wire         cry_nxt;                                    /* combined carry               */
  wire         daa_l1, daa_l2, daa_l3, daa_l4;             /* decimal adjust               */
  wire         daa_l5, daa_h1, daa_h2, daa_h3;
  wire         daa_h4, daa_h5, daa_h6, daa_h7;
  wire         daa1, daa2, daa3, daa4, daa5;
  wire         daa6, daa7;
  wire         hcar_nxt;                                   /* combined half-carry          */
  wire         hi_byte;                                    /* replicate data byte          */
  wire         ld_m_aa, ld_m_ff, ld_m_bb, ld_m_cc;         /* register loads               */
  wire         ld_m_dd, ld_m_ee, ld_m_hh, ld_m_ll;
  wire         ld_a_aa, ld_a_ff, ld_a_bb, ld_a_cc;
  wire         ld_a_dd, ld_a_ee, ld_a_hh, ld_a_ll;
  wire         ld_sp;
  wire         ld_ixh,  ld_ixl,  ld_iyh,  ld_iyl;
  wire         ld_ii,   ld_rr,   ld_tmp;
  wire         ld_dout_io, ld_dout_mem;                    /* load data out                */
  wire         ld_flag;                                    /* load flags                   */
  wire         ld_regf;                                    /* load register file           */
  wire         ld_tflg;                                    /* load temp flag               */
  wire         logic_c;                                    /* logic carry                  */
  wire         logic_hc;                                   /* logic half-carry             */
  wire         one_nxt;                                    /* combined one                 */
  wire         par_bit;                                    /* parity flag                  */
  wire         par_nxt;                                    /* combined parity              */
  wire         shft_c;                                     /* shift carry                  */
  wire         sign_bit;                                   /* sign flag                    */
  wire         sign_nxt;                                   /* combined sign                */
  wire         vector_int;                                 /* int vector enable            */
  wire         zero_bit;                                   /* zero flag                    */
  wire         zero_nxt;                                   /* combined zero                */
  wire   [7:0] bit_mask;                                   /* mask for bit inst            */
  wire   [7:0] daa_out;                                    /* daa result                   */
  wire   [7:0] ff_reg_in;                                  /* register input               */
  wire   [7:0] aa_reg_out, ff_reg_out;                     /* register outputs             */
  wire   [7:0] new_flags;                                  /* new flag byte                */
  wire   [7:0] rst_addr;                                   /* restart address              */
  wire   [7:0] shft_out;                                   /* shift result                 */
  wire  [23:0] adda_full, addb_full;                      /* native address ALU inputs    */
  wire  [15:0] adda_in = adda_full[15:0];                 /* old low-word view            */
  wire  [15:0] addb_in = addb_full[15:0];
  wire  [23:0] addr_sum;                                  /* common address adder         */
  wire  [23:0] addr_alu_full;                             /* native address ALU result    */
  wire  [15:0] adder_out;                                  /* math result                  */
  wire  [15:0] addr_alu8, addr_alu, addr_hl, addr_pc, addr_sp; /* address mux terms            */
  wire  [23:0] addr_reg_in;                                /* address register input       */
  // N3d: declare before ALUOUT port binding (Gowin EX3638/EX1998).
  wire   [7:0] addr_bank_result;
  wire [23:0] alua_full, alub_full;
  wire [15:0] alua_in = alua_full[15:0];
  wire [15:0] alub_in = alub_full[15:0];                           /* alu inputs                   */
  // N3c: ALUOUT drives the native bus; legacy consumers use the low word.
  wire  [23:0] data_bus24;
  wire  [15:0] data_bus = data_bus24[15:0];                /* alu output                   */
  wire  [15:0] de_reg_in;                                  /* register inputs              */
  wire  [15:0] af_reg_out, bc_reg_out;                     /* register outputs             */
  wire  [15:0] de_reg_out, hl_reg_out;
  wire  [15:0] logic_out;                                  /* logic result                 */

  reg          alt_af_reg, alt_bnk_reg;                    /* main/alt select              */
  reg          alu_ovflo;                                  /* final ov                     */
  reg          daa_sel, daa_op;                            /* daa operation                */
  reg          decr_sel, decr_op;                          /* decrement operation          */
  reg          dmar_reg;                                   /* latched dma request          */
  reg          ex_dehl_reg;                                /* special exchange             */
  reg          ief1_reg;                                   /* int enable flag 1            */
  reg          ief2_reg;                                   /* int enable flag 2            */
  reg          imd1_reg;                                   /* int mode 1                   */
  reg          imd2_reg;                                   /* int mode 2                   */
  reg          intr_reg;                                   /* latched int req              */
  reg          ld_dmar, ld_intr;                           /* sample int/dma               */
  wire         ld_pc;                                      /* load pc                      */
  reg          nmi_hld;                                    /* nmi edge tracker             */
  reg          nmi_reg;                                    /* latched nmi req              */
  reg          tflg_nxt, tflg_reg;                         /* temp flag                    */
  reg          valid_dma;                                  /* valid dma request            */
  reg          valid_int, valid_nmi, valid_xhlt;           /* valid int request            */
  reg          word_sel, word_op;                          /* 16-bit operation             */
  reg          xhlt_reg;                                   /* halt exit                    */
  reg    [3:0] page_reg /* synthesis syn_preserve=1 */;
  // N9: decode address/transfer page classes on the SAME edge as page_reg.
  // These are derived control bits, not additional architectural state.
  // Keep the encoded page for CONTROL/MACHINE and the IX/IY bit selection.
  reg page_is_main, page_is_ed, page_is_dd, page_is_fd, page_is_cb;
  reg page_is_index, page_is_indexcb, page_is_intr;
  reg    [7:0] inst_reg;                                   /* instruction register         */
  reg    [7:0] m_aa_reg, m_ff_reg, a_aa_reg, a_ff_reg;
  // N1: native register pairs. Preserve byte write enables and the
  // existing distinct low-word (clearb) and upper-byte (resetb) resets.
  reg   [23:0] m_bc24_reg, m_de24_reg, m_hl24_reg;
  reg   [23:0] a_bc24_reg, a_de24_reg, a_hl24_reg;
  // Read-only aliases keep debugging/test probes compatible.
  wire [7:0] m_bcu_reg = m_bc24_reg[23:16];
  wire [7:0] m_bb_reg = m_bc24_reg[15:8];
  wire [7:0] m_cc_reg = m_bc24_reg[7:0];
  wire [7:0] m_deu_reg = m_de24_reg[23:16];
  wire [7:0] m_dd_reg = m_de24_reg[15:8];
  wire [7:0] m_ee_reg = m_de24_reg[7:0];
  wire [7:0] m_hlu_reg = m_hl24_reg[23:16];
  wire [7:0] m_hh_reg = m_hl24_reg[15:8];
  wire [7:0] m_ll_reg = m_hl24_reg[7:0];
  wire [7:0] a_bcu_reg = a_bc24_reg[23:16];
  wire [7:0] a_bb_reg = a_bc24_reg[15:8];
  wire [7:0] a_cc_reg = a_bc24_reg[7:0];
  wire [7:0] a_deu_reg = a_de24_reg[23:16];
  wire [7:0] a_dd_reg = a_de24_reg[15:8];
  wire [7:0] a_ee_reg = a_de24_reg[7:0];
  wire [7:0] a_hlu_reg = a_hl24_reg[23:16];
  wire [7:0] a_hh_reg = a_hl24_reg[15:8];
  wire [7:0] a_ll_reg = a_hl24_reg[7:0];
  reg   [15:0] ii_reg; // N11b eZ80F91-compatible I[15:0]
  reg    [7:0] rr_reg;
  reg    [7:0] din0_reg, din1_reg;                         /* data input registers         */
  reg    [7:0] dout_io_reg, dout_mem_reg;                  /* data output registers        */
  wire  [15:0] adda_out = addr_alu_full[15:0];              /* legacy address ALU output    */
  reg   [15:0] int_addr;                                   /* interrupt address            */
  reg   [23:0] ix24_reg, iy24_reg;
  wire [15:0] ix_reg = ix24_reg[15:0];
  wire [15:0] iy_reg = iy24_reg[15:0];
  wire [7:0] ixu_reg = ix24_reg[23:16];
  wire [7:0] iyu_reg = iy24_reg[23:16];
  reg   [23:0] pc_reg;                                     /* program counter              */
  reg   [23:0] restart_pc; /* N10b: first opcode/prefix fetch address */
  reg          block_pc_rewind; /* registered PCA -> PCO restart select */
  // N5: one PC bank increment/decrement candidate, in parallel with
  // the low-word increment. Short PC increments use the same low word.
  wire [7:0] pc_inc_bank = pc_reg[23:16] + 8'd1;
  wire [7:0] pc_dec_bank = pc_reg[23:16] - 8'd1;
  wire [15:0] pc_inc_low = pc_reg[15:0] + 16'd1;
  wire pc_low_wrap_inc = &pc_reg[15:0];
  wire [7:0] pc_seq_bank = pc_low_wrap_inc ? pc_inc_bank : pc_reg[23:16];
  reg   [15:0] sp_reg;                                     /* stack pointer                */
  reg   [15:0] tmp_reg;                                    /* temporary register           */
  reg [`ADCTL_IDX:0] addsel_reg  /* synthesis syn_preserve=1 */;
  reg  [`ALUA_IDX:0] alua_reg    /* synthesis syn_preserve=1 */;
  reg  [`ALUB_IDX:0] alub_reg    /* synthesis syn_preserve=1 */;
  reg [`ALUOP_IDX:0] aluop_reg   /* synthesis syn_preserve=1 */;
  // N6: for the exact registered ALU operation A=1, B=PC, ADD,
  // carry16 is equivalent to PC[15:0]==FFFF. Share the existing
  // sequential PC boundary detector; bypass AMUX/BMUX/ALUMATH on the
  // PC upper-byte update path, without changing the original guards.
  wire pc_inc_carry = pc_low_wrap_inc && (alua_reg == `ALUA_ONE) &&
                      (alub_reg == `ALUB_PC) && (aluop_reg == `ALUOP_ADD);
  // v050e9: separate Z80 SPS and ADL SPL. Only the selected pointer
  // is written. Short operations do not modify SPL.
  reg [23:0] spl_reg;
  wire [15:0] sp_active = stack_use_long ? spl_reg[15:0] : sp_reg;
  wire [7:0] spl_inc_bank = spl_reg[23:16] + 8'd1;
  wire [7:0] spl_dec_bank = spl_reg[23:16] - 8'd1;
  wire spl_low_wrap_inc = &spl_reg[15:0];
  wire spl_low_wrap_dec = !(|spl_reg[15:0]);

  // N13d: page-qualified control-transfer classes replace the four
  // former raw CALL/RST/RET/IRET flags. The other predecode flags remain
  // raw opcode classes. None of these are architectural state.
  reg op_call_main, op_rst_main, op_ret_any, op_iret_ed;
  reg op_push_main;
  reg op_pop_main;
  reg op_push_index;
  reg op_pop_index;
  reg op_ex_sp;
  reg op_lea;
  reg op_pea;
  reg op_block;
  reg op_io_block; // N10a: all 28 ED block I/O opcodes
  reg op_io_word;  // RX and repeating 2 forms: BC word counter
  // N13d1: replace five raw transfer classes with five effective
  // page-qualified flags. Read/write requests assume a long transfer;
  // the actual data width is still qualified at use time.
  reg op_abs_rr, op_ind_rr, op_rr_read, op_rr_write, op_ind_to_iy;
  reg op_jpu;
  reg op_jpc;
  reg op_abs_a;
  reg op_ldimm_main;
  reg op_ldimm_index;
  reg op_width;

  // Native ADL control transfers share the existing long stack cycle.
  // N11c: MADL interrupt entry uses the native stack and vector paths.
  // N11e: valid IM0 bus opcodes enter the existing MAIN CALL/RST
  // route. Only a mixed IM0 entry needs a remembered frame kind.
  // The actual instruction capture is at INTB (not INTA).
  assign im0_int = !imd1_reg && !imd2_reg && !nmi_reg;
  wire im0_opcode = ((data_in & 8'hc7) == 8'hc7) || data_in == 8'hcd;
  wire im0_inject = im0_int && state_reg == `sINTB && ld_ctrl && im0_opcode;
  reg im0_mixed;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) im0_mixed <= 1'b0;
    else if (cpu_ce && ld_ctrl) begin
      if (im0_inject) im0_mixed <= madl_mode;
      else if (state_reg == `sWR2B || state_reg == `sINTA)
        im0_mixed <= 1'b0;
    end
  end
  wire native_ctrl = adl_mode && !prefix_valid;
  // CALL suffix encodes caller width in bit 3 and target width in bit 4.
  // RST uses the normal first (operand) suffix for target width.
  wire mixed_call = (prefix_valid || im0_mixed) && op_call_main;
  // N12c3: MADL=1 also saves the originating mode on a bare RST.
  // The destination still follows data_long (ADL if no suffix).
  wire mixed_rst = (prefix_valid || im0_mixed || madl_mode) && op_rst_main;
  wire mixed_push = mixed_call || mixed_rst;
  wire mix_dest_long = mixed_call ? imm_long : data_long;
  wire ctrl_call = (native_ctrl && op_call_main) || mixed_call;
  wire ctrl_rst = (native_ctrl && op_rst_main) || mixed_rst;
  wire mix_call_commit = mixed_push && state_reg == `sWR2B && ld_ctrl && !wait_st;
  // INTR page is set by the accepted INTA, independently of opcode.
  // For MADL=1, ADL is set on that same edge; no need to add MADL
  // to the stack/vector path selection.
  wire ctrl_im2 = adl_mode && page_is_intr && vector_int;
  wire ctrl_irq = adl_mode && page_is_intr &&
                  (vector_int || nmi_reg || imd1_reg);
  // Capture the interrupted mode BEFORE entering ADL, at INTA.
  // SPL and 24-bit bus are then active from the first stack access,
  // including when the interrupted code was running in Z80 mode.
  wire mix_irq_accept = madl_mode && state_reg == `sINTA && ld_ctrl &&
                         (vector_int || nmi_reg || imd1_reg);
  wire mixed_irq = madl_mode && ctrl_irq;
  reg mix_irq_origin_adl;
  reg [1:0] mix_push_phase;
  // Phase 0/1/2 writes PCU/PCH/PCL on a long destination stack.
  // A short destination writes PCH/PCL on SPS, then (ADL origin
  // only) PCU on SPL in phase 3. The final WR2 cycle writes the
  // marker on SPL in every case. Reuse the IRQ phase counter.
  wire mix_frame_push = mixed_irq || mixed_push;
  wire mix_push_start = (mixed_call && state_reg == `sOF2B &&
                         (!imm_long || jp_third) && addsel_reg[`AD_ALU]) ||
                        (mixed_rst && state_reg == `sADR2);
  // N13b: Y80 pseudo-one-hot state decode for address launch.
  // MACHINE resets to zero; all next states are 1 | (1 << n).
  // Use the existing state FF directly, rather than 32-bit equality.
  // No new state, latch, cycle, or change of CE/WAIT.
  wire addr_st_of1b  = state_reg[4]; // sOF1B
  wire addr_st_of2b  = state_reg[6]; // sOF2B
  wire addr_st_if3b  = state_reg[8]; // sIF3B
  wire addr_st_adr2  = state_reg[10]; // sADR2
  wire addr_st_rd1b  = state_reg[12]; // sRD1B
  wire addr_st_rd2b  = state_reg[14]; // sRD2B
  wire addr_st_wr1b  = state_reg[16]; // sWR1B
  wire addr_st_wr2b  = state_reg[18]; // sWR2B
  wire addr_st_pco   = state_reg[22]; // sPCO
  wire addr_st_intb  = state_reg[26]; // sINTB
  wire mix_push_loop = mix_frame_push && addr_st_wr1b &&
                       (mix_push_phase < 2'd2 ||
                        (mixed_push && !mix_dest_long && adl_mode &&
                         mix_push_phase == 2'd2));
  // The first SP-1 comes from the target stack. WR1A/B computes
  // the *next* write address and commits that pointer, not the
  // pointer belonging to the data byte currently being written.
  // N11d1: phase[1] is live only during WR1A/B. Clear the phase
  // on the final WR1B advance so the SP mux need not decode state_reg.
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      mix_irq_origin_adl <= 1'b0;
      mix_push_phase <= 2'd0;
    end else if (cpu_ce && ld_ctrl) begin
      if (mix_irq_accept) begin
        mix_irq_origin_adl <= adl_mode;
        mix_push_phase <= adl_mode ? 2'd0 : 2'd1;
      end else if (im0_inject && madl_mode)
        mix_irq_origin_adl <= adl_mode;
      else if (mix_push_start)
        mix_push_phase <= ((im0_mixed ? mix_irq_origin_adl : adl_mode) && mix_dest_long) ? 2'd0 : 2'd1;
      else if (mix_push_loop) mix_push_phase <= mix_push_phase + 2'd1;
      else if (mix_frame_push && state_reg == `sWR1B)
        mix_push_phase <= 2'd0;
    end
  end
  // Use the existing RD2A/B cycle twice. On the second RD2B the
  // third byte is captured in the shared RET/EX upper-byte register.
  reg im2_vec_third;
  wire im2_vec_loop = ctrl_im2 && addr_st_rd2b && !im2_vec_third;
  wire im2_vec_upper = ctrl_im2 && state_reg == `sRD2B && im2_vec_third;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) im2_vec_third <= 1'b0;
    else if (cpu_ce && ld_ctrl) begin
      if (im2_vec_loop) im2_vec_third <= 1'b1;
      else if (im2_vec_upper) im2_vec_third <= 1'b0;
    end
  end
  // ED C7/D7 always transfer 16 bits; the normal ED47/57 retain
  // the 8-bit I access. No extra instruction cycle.
  wire i16_write = page_is_ed && inst_reg == 8'hc7;
  wire i16_read = page_is_ed && inst_reg == 8'hd7;
  wire i16_hlu_clear = i16_read && data_long &&
                       state_reg == `sIF1B && ld_regf;
  // RET.LIS/LIL and RETI/RETN.LIS/LIL pop the mode byte from SPL.
  // LIS pops optional PCU on SPL, then PCL/PCH on SPS. LIL pops
  // all bytes on SPL. A short-return header uses ADR2 to launch
  // the next read only AFTER the pointer selection has settled.
  wire mixed_ret = prefix_valid && data_long && op_ret_any;
  reg mix_ret_seen, mix_ret_adl, mix_ret_upper_seen;
  wire mix_ret_marker = mixed_ret && !mix_ret_seen && state_reg == `sRD1B;
  wire mix_ret_upper = mixed_ret && !imm_long && mix_ret_seen &&
                       mix_ret_adl && !mix_ret_upper_seen && state_reg == `sRD1B;
  assign mix_ret_head = mix_ret_marker || mix_ret_upper;
  wire mix_ret_commit = mixed_ret && state_reg == `sPCA && ld_ctrl && !wait_st;
  // N13c: parallel stack-width terms. Mixed push retains priority
  // over mixed return; CALL uses the immediate/address width.
  wire stack_ret_take = !mixed_push && mixed_ret;
  wire stack_use_long =
      (data_long && !mixed_call && !stack_ret_take) ||
      (imm_long && (mixed_call || stack_ret_take)) ||
      (mixed_push && mix_push_phase[1]) ||
      (stack_ret_take && (!mix_ret_seen ||
                          (mix_ret_adl && !mix_ret_upper_seen)));
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      mix_ret_seen <= 1'b0;
      mix_ret_adl <= 1'b0;
      mix_ret_upper_seen <= 1'b0;
    end else if (cpu_ce && ld_ctrl) begin
      // Clear at the real instruction decode, not on ADR2 re-entry.
      if (prefix_valid && (state_reg == `sDEC1 || state_reg == `sDEC2)) begin
        mix_ret_seen <= 1'b0;
        mix_ret_upper_seen <= 1'b0;
      end else if (mix_ret_marker) begin
        mix_ret_seen <= 1'b1;
        mix_ret_adl <= data_in[0];
      end else if (mix_ret_upper)
        mix_ret_upper_seen <= 1'b1;
    end
  end
  // op_ret_any includes ED RETI/RETN; op_iret_ed distinguishes them.
  wire ctrl_iret = (native_ctrl || (prefix_valid && data_long)) && op_iret_ed;
  wire ctrl_ret = (native_ctrl && op_ret_any) || mixed_ret;
  wire ctrl_push = ctrl_call || ctrl_rst;
  // A single extra-cycle flag is shared by long PUSH, POP, EX (SP),
  // native CALL, RET and RST.
  // PUSH repeats WR1A/B before the final low-byte write.
  // POP repeats RD2A/B. EX repeats both RD2A/B and WR2A/B.
  // N7c: decode the stack instruction pages in parallel. The page
  // signal is late on the N7b2a address-launch critical path.
  wire stack_main_page = page_is_main;
  wire stack_index_page = page_is_index;
  wire stack_page = stack_main_page || stack_index_page;
  // v050e12: native LEA/PEA use the existing IX/IY signed-displacement
  // low-word path. PEA adds the same third stack cycle as PUSH rr.
  wire lea24 = data_long && page_is_ed && op_lea;
  wire pea24 = data_long && page_is_ed && op_pea;
  wire lea_wr = lea24 && state_reg == `sIF1B && ld_regf;
  // N13d: CALL/RET/RST classes already carry their page qualification.
  // Keep the native-only guard; DD/FD use only their index classes.
  // Mixed CALL/RST already repeat WR1B with mix_push_phase.
  // Do not also request the ordinary third-byte loop on their final
  // WR1B (including MADL bare RST and mixed IM0 CALL/RST).
  wire stack_main_push_op = (stack_main_page && op_push_main) ||
                           (native_ctrl && !im0_mixed &&
                            (op_call_main || (op_rst_main && !madl_mode)));
  wire stack_main_pop_op = (stack_main_page && op_pop_main) ||
                          (native_ctrl && op_ret_any && !op_iret_ed);
  wire stack_push = ctrl_irq || mixed_push || pea24 || (data_long &&
                    (stack_main_push_op ||
                     (stack_index_page && op_push_index)));
  wire stack_pop = ctrl_iret || mixed_ret || (data_long &&
                   (stack_main_pop_op ||
                    (stack_index_page && op_pop_index)));
  wire stack_ex = data_long && stack_page && op_ex_sp;
  // AF has a zero dummy upper byte, not an upper architectural register.
  wire stack_af = page_is_main && inst_reg[5:4] == 2'b11 &&
                  (stack_push || stack_pop) && !ctrl_push && !ctrl_ret;
  reg stack_third;
  reg [7:0] stack_ex_upper;
  // N7c/N13d: combine opcode/state requests in parallel. The MAIN
  // requests are already page-qualified. The original third-byte
  // repeat and transaction timing are retained without a new stage.
  wire stack_wr1b = addr_st_wr1b;
  wire stack_rd2b = addr_st_rd2b;
  wire stack_wr2b = addr_st_wr2b;
  wire stack_main_extra = (stack_main_push_op && stack_wr1b) ||
                          (stack_main_pop_op && stack_rd2b);
  wire stack_index_extra = (op_push_index && stack_wr1b) ||
                           (op_pop_index && stack_rd2b);
  wire stack_ex_extra = op_ex_sp && (stack_rd2b || stack_wr2b);
  assign stack_loop = mix_push_loop || (!stack_third &&
                      ((ctrl_irq && !mixed_irq && stack_wr1b) ||
                       ((ctrl_iret && !mixed_ret || mixed_ret && imm_long && mix_ret_adl) && stack_rd2b) ||
                       (pea24 && stack_wr1b) ||
                       (data_long &&
                        (stack_main_extra ||
                         (stack_index_page && stack_index_extra) ||
                         (stack_page && stack_ex_extra)))));
  wire stack_read_upper = stack_third && state_reg == `sRD2B;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      stack_third <= 1'b0;
      stack_ex_upper <= 8'h00;
    end else if (cpu_ce && ld_ctrl) begin
      if (stack_loop && !mix_frame_push) stack_third <= 1'b1;
      else if (stack_third && (state_reg == `sWR1B ||
                               state_reg == `sRD2B ||
                               state_reg == `sWR2B))
        stack_third <= 1'b0;
      if (((stack_ex || ctrl_ret) && stack_read_upper) || im2_vec_upper || mix_ret_upper)
        stack_ex_upper <= data_in;
    end
  end
  wire stack_pop_upper_wr = stack_pop && !ctrl_ret && !stack_af && stack_read_upper && ld_ctrl;
  wire stack_ex_upper_wr = stack_ex && state_reg == `sIF1B && ld_regf;
  wire [23:0] bc_long = alt_bnk_reg ? a_bc24_reg : m_bc24_reg;
  wire [23:0] de_long = alt_bnk_reg ? a_de24_reg : m_de24_reg;
  wire [23:0] hl_long = alt_bnk_reg ? a_hl24_reg : m_hl24_reg;
  wire [23:0] ix_long = ix24_reg;
  wire [23:0] iy_long = iy24_reg;
  // v050e11: native ADL memory-block transfer/compare (ED A0/A1/A8/A9,
  // B0/B1/B8/B9). I/O block and width-prefix semantics are separate.
  // N10a: data width (not persistent ADL) controls block operands.
  wire block24 = data_long && page_is_ed && op_block;
  wire io_block24 = data_long && page_is_ed && op_io_block;
  wire io_word24 = io_block24 && op_io_word;
  wire block_addr_class = block24 || io_block24;
  // Existing word-ALU operation and shared word destination decoder.
  // For I/O families only whole HL/DE/BC writes use the upper byte;
  // independently written B and C must preserve BCU.
  wire io_block_hl_wr = io_block24 && ld_regf &&
                        wr_addr[`WR_HH] && wr_addr[`WR_LL] &&
                        alub_reg[`AB_HL] && (aluop_reg == `ALUOP_ADD);
  wire io_block_de_wr = io_word24 && ld_regf &&
                        wr_addr[`WR_DD] && wr_addr[`WR_EE] &&
                        alub_reg[`AB_DE] && (aluop_reg == `ALUOP_ADD);
  wire io_count_cycle = io_word24 &&
                        (state_reg == `sRD1A || state_reg == `sRD2A);
  wire block_count_cycle = block24 && (state_reg == `sRD1A || state_reg == `sRD2A);
  wire block_bc_last = (bc_long == 24'd1);
  wire block_bc_wr = block_count_cycle && ld_regf;
  wire block_de_wr = block24 && !inst_reg[0] && ld_regf &&
                     (state_reg == `sRD2B || state_reg == `sIF1B);
  wire block_hl_wr = block24 && ld_regf &&
                     ((!inst_reg[0] && (state_reg == `sWR1B || state_reg == `sWR2B)) ||
                      (inst_reg[0] && state_reg == `sBLK2));
  wire block_step_wr = block_bc_wr || block_de_wr || block_hl_wr ||
                       io_block_hl_wr || io_block_de_wr || (io_count_cycle && ld_regf);
  // Early block boundary tests: BC decrements; HL/DE follow direction.
  wire block_wrap =
      (alub_reg[`AB_BC] && !(|bc_reg_out)) ||
      (alub_reg[`AB_DE] && (inst_reg[3] ? !(|de_reg_out) : (&de_reg_out))) ||
      (alub_reg[`AB_HL] && (inst_reg[3] ? !(|hl_reg_out) : (&hl_reg_out)));
  // Shared upper byte of the existing registered B operand selection.
  wire [7:0] rr_step_upper = alub_full[23:16];
  // Match the low-word writeback in IF1B, including its wait_st guard.
  // Do not require ld_ctrl here: low-word writeback may occur on the
  // first stalled fetch cycle. Subsequent stalled cycles do not repeat it.
  wire upper_step_wr = data_long && (state_reg == `sIF1B) && !wait_st &&
                       opcode_pair[12] && !inst_reg[2] && opcode_pair[3];
  wire upper_imm_wr = ld_ctrl && !wait_st &&
                      (state_reg == `sOF2B) &&
                      ((jp_third && ld_imm24) || ld_imm_zero);
  // N2: the native ALUMATH result supplies both low and upper lanes.
  // Keep the old raw-carry observation available to regression probes.
  wire rr_math_sub = (aluop_reg == `ALUOP_SBC);
  wire [7:0] rr_math_a = alua_full[23:16];
  wire [8:0] rr_math_result = {carry24 ^ rr_math_sub, adder_full[23:16]};
  // Block address native sum selection. N7b shares the fallback
  // bank adjustment with indexed addressing below; register writes
  // still use their original arithmetic path.
  wire block_native_addr = (aluop_reg == `ALUOP_ADD) &&
      ((inst_reg[3] && (alua_reg == `ALUA_M1)) ||
       (!inst_reg[3] && (alua_reg == `ALUA_ONE))) &&
      ((alub_reg == `ALUB_HL) || (alub_reg == `ALUB_DE));
  wire [7:0] upper_arith_data = adder_full[23:16];
  wire rr_math_kind = ((((page_is_main) || (page_is_dd) ||
                       (page_is_fd)) &&
                       opcode_pair[12] && opcode_pair[6] && opcode_pair[1]) ||
                     ((page_is_ed) && opcode_pair[13] &&
                       !inst_reg[2] && opcode_pair[2]));
  wire rr_math_wr = data_long && (state_reg == `sIF1B) && !wait_st && rr_math_kind;
  wire rr_math_carry = carry24;
  wire rr_math_zero = !(|adder_full);
  wire rr_math_overflow = ((rr_math_a[7] ^ rr_step_upper[7]) == rr_math_sub) &&
                           (rr_math_a[7] ^ rr_math_result[7]);

  // Absolute word transfers: BC/DE/HL/IX/IY and SPS/SPL.
  assign abs_rr_opcode = op_abs_rr;
  // Extended register indirect LD, 10 forms in each of ED/DD/FD.
  // DD/FD 31/37/3E/3F select the opposite/same index register.
  // Do not include these in abs_rr_opcode: no 24-bit immediate fetch.
  wire ind_rr_index = page_is_index;
  wire ind_rr_opcode = data_long && op_ind_rr;
  wire ind_rr_read = !inst_reg[3]; // retained for simulation/debug observation
  wire ind_rr_to_iy = op_ind_to_iy;
  // Retain the encoded destination as a simulation/debug observation.
  // The hardware write/read selector below no longer depends on it.
  wire [2:0] ind_rr_dest = inst_reg[5:4] != 2'b11 ? {1'b0, inst_reg[5:4]} :
      (ind_rr_to_iy ? 3'd4 : 3'd3);
  // Read/write direction is predecoded along with the page and opcode.
  // Keep the old raw observation, including when no long transfer is active.
  wire rr_xfer_read = ind_rr_opcode ? ind_rr_read : inst_reg[3];
  assign abs_rr_loop = data_long && !abs_rr_third &&
                      ((op_rr_read && addr_st_rd2b) ||
                       (op_rr_write && addr_st_wr2b));
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) abs_rr_third <= 1'b0;
    else if (cpu_ce && ld_ctrl) begin
      if (abs_rr_loop) abs_rr_third <= 1'b1;
      else if (abs_rr_third && ((state_reg == `sRD2B) ||
                                (state_reg == `sWR2B)))
        abs_rr_third <= 1'b0;
    end
  end
  // Absolute LD keeps its original width-independent qualification here;
  // indirect LD still requires data_long. Only the read direction decode
  // is shared with the loop request; keep the existing CE and state guard.
  wire upper_mem_wr = abs_rr_third && op_rr_read && (abs_rr_opcode || data_long) &&
                      (state_reg == `sRD2B) && ld_ctrl;
  // Shared upper-byte transfer mux: BC/DE/HL/IX/IY/SPL, and dummy AF.
  wire abs_sp_opcode = page_is_ed && inst_reg[5:4] == 2'b11 &&
                       abs_rr_opcode;
  wire imm_sp_opcode = page_is_main && inst_reg == 8'h31;
  // v050e12c: one transfer destination decoder for the third-byte
  // immediate, memory and stack operations. SP stays in its own block.
  wire [2:0] abs_rr_dest = ind_rr_opcode ? ind_rr_dest :
                           (page_is_dd) ? 3'd3 :
                           (page_is_fd) ? 3'd4 :
                           (abs_sp_opcode || (imm_sp_opcode && ld_imm_dest)) ? 3'd5 :
                           stack_af ? 3'd6 :
                           (page_is_ed || stack_push || stack_pop || ld_imm_dest) ?
                           {1'b0, inst_reg[5:4]} : 3'd2;
  // N7b2: decode the third-byte transfer into one-hot enables directly.
  // Eliminate the encoder -> equality decoder on the hardware path.
  // Priority is unchanged: indirect, DD, FD, SP, AF (no upper byte),
  // opcode pair field, default HL. In particular a normal field of
  // 2'b11 selects IX (legacy encoded 3), not SPL.
  wire xfer_dd = (page_is_dd);
  wire xfer_fd = (page_is_fd);
  wire xfer_sp_req = abs_sp_opcode || (imm_sp_opcode && ld_imm_dest);
  wire xfer_field_req = (page_is_ed) || stack_push || stack_pop || ld_imm_dest;
  wire xfer_normal = !ind_rr_opcode && !xfer_dd && !xfer_fd;
  wire xfer_base = xfer_normal && !xfer_sp_req && !stack_af;
  wire xfer_take_ind_pair = ind_rr_opcode && (inst_reg[5:4] != 2'b11);
  wire xfer_take_ind_index = ind_rr_opcode && (inst_reg[5:4] == 2'b11);
  wire xfer_take_field = xfer_base && xfer_field_req;
  wire xfer_take_pair = xfer_take_ind_pair || xfer_take_field;
  wire xfer_take_default = xfer_base && !xfer_field_req;
  wire [5:0] rr_transfer_sel;
  assign rr_transfer_sel[0] = xfer_take_pair && (inst_reg[5:4] == 2'b00);
  assign rr_transfer_sel[1] = xfer_take_pair && (inst_reg[5:4] == 2'b01);
  assign rr_transfer_sel[2] = (xfer_take_pair && (inst_reg[5:4] == 2'b10)) ||
                              xfer_take_default;
  assign rr_transfer_sel[3] = (!ind_rr_opcode && xfer_dd) ||
                              (xfer_take_ind_index && !ind_rr_to_iy) ||
                              (xfer_take_field && (inst_reg[5:4] == 2'b11));
  assign rr_transfer_sel[4] = (!ind_rr_opcode && !xfer_dd && xfer_fd) ||
                              (xfer_take_ind_index && ind_rr_to_iy);
  assign rr_transfer_sel[5] = xfer_normal && xfer_sp_req;
  wire [7:0] abs_rr_store_upper =
      ({8{rr_transfer_sel[0]}} & bc_long[23:16]) |
      ({8{rr_transfer_sel[1]}} & de_long[23:16]) |
      ({8{rr_transfer_sel[2]}} & hl_long[23:16]) |
      ({8{rr_transfer_sel[3]}} & ixu_reg) |
      ({8{rr_transfer_sel[4]}} & iyu_reg) |
      ({8{rr_transfer_sel[5]}} & spl_reg[23:16]);
  wire upper_step_valid = upper_step_wr &&
                          (((page_is_main) && !opcode_pair[11]) ||
                           (((page_is_dd) || (page_is_fd)) &&
                            opcode_pair[10]));
  // v050e12b: select data by instruction class, not by the late
  // write pulse. These classes are mutually exclusive for a given page
  // and opcode. Data is don't-care when no upper register is written.
  wire upper_src_lea = lea24;
  wire upper_src_ex = stack_ex;
  wire upper_src_mem = ld_imm24 || abs_rr_opcode || ind_rr_opcode || stack_pop;
  wire upper_src_arith = !(upper_src_lea || upper_src_ex || upper_src_mem || ld_imm_zero);
  // ALUOUT performs the same upper-lane selection; retain this read alias.
  wire [7:0] upper_write_data = data_bus24[23:16];
  // v050e12c: reuse the original 16-bit register-write selection.
  // A two-byte write selects the same register pair in the upper lane:
  // no independent opcode/page -> destination decode for arithmetic,
  // LEA, block step or EX (SP). The original long-write qualification
  // remains essential: an 8-bit LD/ALU/MLT must not alter an upper byte.
  wire [4:0] upper_word_sel = {
      wr_addr[`WR_IYH] && wr_addr[`WR_IYL],
      wr_addr[`WR_IXH] && wr_addr[`WR_IXL],
      wr_addr[`WR_HH] && wr_addr[`WR_LL],
      wr_addr[`WR_DD] && wr_addr[`WR_EE],
      wr_addr[`WR_BB] && wr_addr[`WR_CC]};
  wire upper_pair_wr = upper_step_valid || rr_math_wr ||
                       stack_ex_upper_wr || lea_wr || block_step_wr || i16_hlu_clear;
  // Unlike the common pair writes, the third byte of LD/POP is
  // committed before the legacy IF1B low-word write. Reuse the transfer
  // decoder for that byte; preserve the existing cycle and WAIT guards.
  wire upper_early_wr = upper_imm_wr || upper_mem_wr || stack_pop_upper_wr;
  wire [4:0] upper_dest_ce = ({5{upper_pair_wr}} & upper_word_sel) |
                            ({5{upper_early_wr}} & rr_transfer_sel[4:0]);
  // v050e8: exchange the upper DE/HL bytes on exactly the same CE as
  // the existing lower-word exchange. EXX already selects the same
  // main/alternate bank for both lower and upper register bytes.
  wire upper_ex_dehl = data_long && ex_dehl_reg &&
                       (state_reg == `sIF1B) && ld_regf &&
                       wr_addr[`WR_DD] && wr_addr[`WR_EE] &&
                       wr_addr[`WR_HH] && wr_addr[`WR_LL];
  // Same organization as the original low-byte register interface:
  // common data, independent register enables, local EX data selection.
  wire ld_m_bcu = !alt_bnk_reg && !upper_ex_dehl && upper_dest_ce[0];
  wire ld_a_bcu =  alt_bnk_reg && !upper_ex_dehl && upper_dest_ce[0];
  wire ld_m_deu = !alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[1]);
  wire ld_a_deu =  alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[1]);
  wire ld_m_hlu = !alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[2]);
  wire ld_a_hlu =  alt_bnk_reg && (upper_ex_dehl || upper_dest_ce[2]);
  wire ld_ixu = !upper_ex_dehl && upper_dest_ce[3];
  wire ld_iyu = !upper_ex_dehl && upper_dest_ce[4];
  wire [7:0] upper_de_data = upper_ex_dehl ? hl_long[23:16] : upper_write_data;
  wire [7:0] upper_hl_data = upper_ex_dehl ? de_long[23:16] :
                              i16_read ? 8'h00 : upper_write_data;
  // N3c: use the common ALUOUT bus and retain both local exchange muxes.
  // No new clock enable, register, state, or address-selection logic.
  wire [23:0] de_write_data24 = {upper_de_data, de_reg_in};
  wire [23:0] hl_write_data24 = {upper_hl_data, data_bus};
  // SPL is written only in the SP register block below.
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      m_bc24_reg[23:16] <= 8'h00; m_de24_reg[23:16] <= 8'h00; m_hl24_reg[23:16] <= 8'h00;
      a_bc24_reg[23:16] <= 8'h00; a_de24_reg[23:16] <= 8'h00; a_hl24_reg[23:16] <= 8'h00;
      ix24_reg[23:16] <= 8'h00; iy24_reg[23:16] <= 8'h00;
    end else if (cpu_ce) begin
      if (ld_m_bcu) m_bc24_reg[23:16] <= data_bus24[23:16];
      if (ld_a_bcu) a_bc24_reg[23:16] <= data_bus24[23:16];
      if (ld_m_deu) m_de24_reg[23:16] <= de_write_data24[23:16];
      if (ld_a_deu) a_de24_reg[23:16] <= de_write_data24[23:16];
      if (ld_m_hlu) m_hl24_reg[23:16] <= hl_write_data24[23:16];
      if (ld_a_hlu) a_hl24_reg[23:16] <= hl_write_data24[23:16];
      if (ld_ixu) ix24_reg[23:16] <= data_bus24[23:16];
      if (ld_iyu) iy24_reg[23:16] <= data_bus24[23:16];
    end
  end


  /*****************************************************************************************/
  /*                                                                                       */
  /* input synchronization                                                                 */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      nmi_hld    <= 1'b0;
      valid_dma  <= 1'b0;
      valid_int  <= 1'b0;
      valid_nmi  <= 1'b0;
      valid_xhlt <= 1'b0;
      end
    else if (cpu_ce) begin
      nmi_hld    <= (nmi_req && !valid_nmi) || (!(ivec_rd && nmi_reg) && nmi_hld);
      valid_dma  <= dma_req;
      valid_int  <= nmi_req || nmi_hld || ((&ief_ctl[1:0] || ief1_reg) && int_req);
      valid_nmi  <= nmi_req || nmi_hld;
      valid_xhlt <= !dma_req && (nmi_req || nmi_hld || (ief1_reg && int_req));
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt mode and enables                                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      ief1_reg   <= 1'b0;
      ief2_reg   <= 1'b0;
      imd1_reg   <= 1'b0;
      imd2_reg   <= 1'b0;
      end
    else if (cpu_ce) begin
      if (|ief_ctl[2:1]) ief1_reg <= (ief_ctl[1]) ? ief_ctl[0] : (ief_ctl[0] && ief2_reg);
      if (|ief_ctl[2:1]) ief2_reg <= (ief_ctl[1]) ? ief_ctl[0] :
                                     (ief_ctl[0]) ? ief2_reg   : (nmi_reg && ief1_reg);
      if (|imd_ctl)      imd1_reg <= imd_ctl[1] && !imd_ctl[0];
      if (|imd_ctl)      imd2_reg <= &imd_ctl;
      end
    end

  assign vector_int = imd2_reg && !nmi_reg;

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt pending                                                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (pc_sel or wait_st) begin
    case (pc_sel)
      `PC_DMA,                                             /* dma xfer dma sample          */
      `PC_INT:  ld_dmar = 1'b1;                            /* block inst dma sample        */
      `PC_NILD: ld_dmar = !wait_st;                        /* inst end dma sample          */
      default:  ld_dmar = 1'b0;
      endcase
    end

  always @ (pc_sel or wait_st) begin
    case (pc_sel)
      `PC_INT:  ld_intr = 1'b1;                            /* block inst int sample        */
      `PC_NILD: ld_intr = !wait_st;                        /* inst end int sample          */
      default:  ld_intr = 1'b0;
      endcase
    end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      dmar_reg <= 1'b0;
      intr_reg <= 1'b0;
      nmi_reg  <= 1'b0;
      xhlt_reg <= 1'b0;
      end
    else if (cpu_ce) begin
      if (ld_dmar) dmar_reg <= valid_dma;
      if (ld_intr) intr_reg <= !valid_dma && (valid_nmi || (ief1_reg && valid_int));
      if (ld_intr) nmi_reg  <= !valid_dma &&  valid_nmi;
      if (ld_intr) xhlt_reg <= !valid_dma &&  valid_xhlt;
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* register control                                                                      */
  /*                                                                                       */
  /*****************************************************************************************/
  // Factor PC data-write CE before the override encoder. Keep the
  // original effective pc_sel for interrupt/DMA sampling unchanged.
  wire raw_pc_write = (pc_sel_raw == `PC_LD) ||
      ((pc_sel_raw == `PC_NILD) && !((ief1_reg && valid_int) || valid_nmi || valid_dma)) ||
      ((pc_sel_raw == `PC_NILD2) && !(intr_reg || dmar_reg));
  assign ld_pc = !wait_st && (width_dec ||
                  (!(abs_rr_loop || stack_loop || im2_vec_loop) && raw_pc_write));

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      alt_af_reg  <= 1'b0;
      alt_bnk_reg <= 1'b0;
      ex_dehl_reg <= 1'b0;
      end
    else if (cpu_ce) begin
      alt_af_reg  <= ex_af_pls   ^ alt_af_reg;
      alt_bnk_reg <= ex_bank_pls ^ alt_bnk_reg;
      ex_dehl_reg <= ex_dehl_inst && ld_ctrl;
      end
    end

  assign ld_flag = (sflg_en || zflg_en || |hflg_ctl || |pflg_ctl || |nflg_ctl ||
                    cflg_en) && !wait_st;
  // N12b: commit these ED control operations on the accepted DEC2
  // transition. wait_st is the previous CE's stall history, so it
  // may still be high on WAIT release. ld_ctrl alone qualifies commit.
  wire ed_ctrl_commit = (state_reg == `sDEC2) && page_is_ed && ld_ctrl;
  wire mb_commit = adl_mode && ed_ctrl_commit;
  // N12: native or width-prefixed conditional JP consumes the third
  // immediate (if imm_long), even if the condition is false.
  // Preserve the original unprefixed Z80 JP cc datapath.
  wire jp_abs = page_is_main &&
                (op_jpu || ((adl_mode || prefix_valid) && op_jpc));
  // Use the existing PCO PC-write/target-launch cycle for JP (HL/IX/IY).
  // The short destination takes MBASE; the long one uses the selected
  // register upper byte. The old, unprefixed Z80 route stays untouched.
  wire ctrl_indirect = (adl_mode || prefix_valid) && stack_page && inst_reg == 8'he9;
  wire jp_indirect_commit = ctrl_indirect && state_reg == `sPCO &&
                            ld_ctrl && !wait_st;
  // N12c1: relative branches retain the persistent PC width. A width
  // suffix does not change ADL for JR/DJNZ or their signed displacement.
  wire ctrl_rel = adl_mode && page_is_main &&
                  (inst_reg == 8'h10 || inst_reg == 8'h18 ||
                   (inst_reg & 8'he7) == 8'h20);
  // A signed byte can cross a 64 KiB boundary only from 00xx/FFxx.
  // Check the low-byte carry independently of the 16-bit ALUMATH;
  // like SPL, select the adjusted upper byte on the data path.
  wire [8:0] pc_rel_low_sum = {1'b0, pc_reg[7:0]} + {1'b0, din0_reg};
  wire pc_rel_wrap = din0_reg[7] ?
                     (!(|pc_reg[15:8]) && !pc_rel_low_sum[8]) :
                     ((&pc_reg[15:8]) && pc_rel_low_sum[8]);
  wire [7:0] pc_rel_adjusted = din0_reg[7] ? pc_dec_bank : pc_inc_bank;
  wire [7:0] pc_rel_bank = pc_rel_wrap ?
                           pc_rel_adjusted : pc_reg[23:16];
  // N10b: use the actual first opcode fetch address, not PC (which
  // already advances in IF1A). IF1B is also used for width-prefix
  // continuation, so prefix_pending excludes that subsequent byte.
  // Ordinary ED/DD/FD/CB continuation takes IF2B/IF3B instead.
  // mem_fetch_addr is the PRE-edge address latched by EXTINT.
  wire restart_pc_capture = state_reg == `sIF1B && ld_ctrl &&
                            mem_fetch_valid && !prefix_pending;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb)
      restart_pc <= 24'h000000;
    else if (cpu_ce && restart_pc_capture)
      restart_pc <= mem_fetch_addr;
  end
  // Repeating block instructions exit via PCA -> PCO. A complete
  // repeat keeps PC; an early interrupt/DMA exit restores restart_pc.
  // Register the early-exit selection alongside the existing ALU
  // controls in PCA; do not introduce a late state->AMUX constant path.
  wire block_repeat = page_is_ed && (op_block || op_io_block) &&
                      (inst_reg[4] || op_io_word);
  always @(posedge clkc or negedge resetb) begin
    if (!resetb)
      block_pc_rewind <= 1'b0;
    else if (cpu_ce && ld_ctrl)
      block_pc_rewind <= state_reg == `sPCA && block_repeat && !tflg_reg;
  end
  // Native normal completion still uses the current PC bank.
  // Early exit selects the saved full address in BOTH ADL and Z80
  // mode (short-mode fetch bank is already MBASE).
  wire block_pc_target = (adl_mode && block_repeat && addr_st_pco) ||
                         block_pc_rewind;
  wire [7:0] block_pc_bank = block_pc_rewind ? restart_pc[23:16] : pc_reg[23:16];
  // Select only the low PC data lane here. The existing bank priority
  // includes restart_pc above; do not add a feedback mux to all ALU users.
  wire [15:0] pc_low_write =
      ({16{!block_pc_rewind}} & data_bus) |
      ({16{block_pc_rewind}} & restart_pc[15:0]);
  wire ctrl_target = ((ctrl_push || (ctrl_irq && !ctrl_im2)) &&
                      addr_st_wr2b) || (ctrl_im2 && addr_st_pco);
  wire [7:0] ctrl_target_bank = (mixed_push && !mix_dest_long) ? mbase :
                                    ctrl_im2 ? stack_ex_upper :
                                    (ctrl_rst || ctrl_irq) ? 8'h00 : jp_upper;
  wire [7:0] ctrl_indirect_bank = data_long ? rr_step_upper : mbase;
  // N7b1: decode priority once, then gate each PC bank in parallel.
  // Preserve the N7b ordering even if several requests are asserted.
  // RST/CALL, RET, JP (rr), JR and block restart retain their own banks.
  wire [4:0] pc_bank_req = {
      block_pc_target, ctrl_target,
      (ctrl_ret && state_reg == `sPCA),
      (ctrl_indirect && state_reg == `sPCO),
      (ctrl_rel && state_reg == `sPCA)};
  wire [4:0] pc_bank_take;
  assign pc_bank_take[4] = pc_bank_req[4];
  assign pc_bank_take[3] = pc_bank_req[3] && !pc_bank_req[4];
  assign pc_bank_take[2] = pc_bank_req[2] && !(|pc_bank_req[4:3]);
  assign pc_bank_take[1] = pc_bank_req[1] && !(|pc_bank_req[4:2]);
  assign pc_bank_take[0] = pc_bank_req[0] && !(|pc_bank_req[4:1]);
  wire pc_bank_default = !(|pc_bank_req);
  wire pc_bank_step = pc_inc_carry && state_reg != `sPCA;
  wire [7:0] pc_bank_write =
      ({8{pc_bank_take[4]}} & block_pc_bank) |
      ({8{pc_bank_take[3]}} & ctrl_target_bank) |
      ({8{pc_bank_take[2] && !(mixed_ret && !mix_ret_adl)}} & stack_ex_upper) |
      ({8{pc_bank_take[2] && mixed_ret && !mix_ret_adl}} & mbase) |
      ({8{pc_bank_take[1]}} & ctrl_indirect_bank) |
      ({8{pc_bank_take[0]}} & pc_rel_bank) |
      ({8{pc_bank_default && adl_mode && pc_bank_step}} & pc_inc_bank) |
      ({8{pc_bank_default && adl_mode && !pc_bank_step}} & pc_reg[23:16]) |
      ({8{pc_bank_default && !adl_mode}} & mbase);
  wire abs_mem24 = imm_long && ((page_is_main && op_abs_a) || abs_rr_opcode);
  // N12a4: production immediate LD. The N12a3a hardware tests passed
  // with both diagnostic bits enabled; remove the temporary control
  // and retain exactly those operand-fetch and writeback predicates.
  wire ld_imm_opcode = (page_is_main && op_ldimm_main) ||
                       (ind_rr_index && op_ldimm_index);
  wire ld_imm24 = data_long && imm_long && ld_imm_opcode;
  // LIS: zero-extend the two-byte immediate into the long register.
  wire ld_imm_zero = data_long && !imm_long && ld_imm_opcode;
  wire ld_imm_dest = ld_imm24 || ld_imm_zero;
  // SIL: consume the third immediate byte, write only the low word.
  wire ld_imm_sil3 = !data_long && imm_long && ld_imm_opcode;
  wire imm3_kind = ((jp_abs || ctrl_call) && imm_long) ||
                   ld_imm24 || ld_imm_sil3 || abs_mem24;
  wire jp_commit = jp_abs && (state_reg == `sPCA) && ld_ctrl && !wait_st;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin jp_third <= 0; jp_upper <= 0; end
    else if (cpu_ce && ld_ctrl) begin
      if (state_reg == `sOF2B && imm3_kind) begin
        if (!jp_third) jp_third <= 1;
        else begin jp_upper <= data_in; jp_third <= 0; end
      end
    end
  end
  wire width_opcode = op_width;
  // N13c: preselect the effective instruction widths on the SAME edge
  // as the old ADL/prefix state changes. No extra cycle or raw-width mux
  // on the address ALU, stack selection, or register writeback paths.
  wire adl_enter = mix_irq_accept || (im0_inject && madl_mode);
  assign adl_mode_write = adl_enter || mix_ret_commit || mix_call_commit ||
                          ((jp_commit || jp_indirect_commit) && prefix_valid);
  assign adl_mode_value = adl_enter ? 1'b1 :
                          mix_ret_commit ? mix_ret_adl :
                          mix_call_commit ? mix_dest_long : data_long;
  wire prefix_width_set = ld_ctrl && state_reg == `sDEC1 && width_opcode;
  wire prefix_width_clear = ld_ctrl &&
      ((state_reg == `sIF1B && !prefix_pending) ||
       state_reg == `sINTA || state_reg == `sDMA1);
  wire adl_mode_after = adl_mode_write ? adl_mode_value : adl_mode;
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      data_long <= 1'b0;
      imm_long <= 1'b0;
    end else if (cpu_ce) begin
      // Clearing the prefix takes priority, exactly as before. If ADL
      // changes on this edge, use the NEW mode, not the old ADL FF.
      if (prefix_width_clear) begin
        data_long <= adl_mode_after;
        imm_long <= adl_mode_after;
      end else if (prefix_width_set) begin
        data_long <= inst_reg[3];
        imm_long <= inst_reg[4];
      end else if (!prefix_valid && adl_mode_write) begin
        data_long <= adl_mode_value;
        imm_long <= adl_mode_value;
      end
    end
  end
  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      madl_mode <= 1'b0;
      prefix_valid <= 1'b0;
      prefix_pending <= 1'b0;
    end else if (cpu_ce && ld_ctrl) begin
      if (ed_ctrl_commit) begin
        if (inst_reg == 8'h7d) madl_mode <= 1'b1;
        if (inst_reg == 8'h7e) madl_mode <= 1'b0;
      end
      if (state_reg == `sDEC1) begin
        prefix_pending <= width_opcode;
        if (width_opcode) begin
          prefix_valid <= 1'b1;
        end
      end
      if (state_reg == `sIF1B) begin
        if (!prefix_pending) prefix_valid <= 1'b0;
        prefix_pending <= 1'b0;
      end
      if (state_reg == `sINTA || state_reg == `sDMA1) begin
        prefix_valid <= 1'b0;
        prefix_pending <= 1'b0;
      end
    end
  end
  wire mb_write = mb_commit && (inst_reg == 8'h6d);
  wire mb_read  = mb_commit && (inst_reg == 8'h6e);
  assign ld_regf = wr_addr[`WR_REG] && !wait_st;

  /*****************************************************************************************/
  /*                                                                                       */
  /* cpu register interface                                                                */
  /*                                                                                       */
  /*****************************************************************************************/
  assign ff_reg_in    = (ld_flag)     ? new_flags : data_bus[7:0];
  assign de_reg_in    = (ex_dehl_reg) ? hl_reg_out : data_bus;

  assign ld_m_aa =   ld_regf && wr_addr[`WR_AA] && !alt_af_reg;
  assign ld_m_ff = ((ld_regf && wr_addr[`WR_FF]) || ld_flag) && !alt_af_reg;
  assign ld_m_bb =   ld_regf && wr_addr[`WR_BB] && !alt_bnk_reg;
  assign ld_m_cc =   ld_regf && wr_addr[`WR_CC] && !alt_bnk_reg;
  assign ld_m_dd =   ld_regf && wr_addr[`WR_DD] && !alt_bnk_reg;
  assign ld_m_ee =   ld_regf && wr_addr[`WR_EE] && !alt_bnk_reg;
  assign ld_m_hh =   ld_regf && wr_addr[`WR_HH] && !alt_bnk_reg;
  assign ld_m_ll =   ld_regf && wr_addr[`WR_LL] && !alt_bnk_reg;
  assign ld_a_aa =   ld_regf && wr_addr[`WR_AA] &&  alt_af_reg;
  assign ld_a_ff = ((ld_regf && wr_addr[`WR_FF]) || ld_flag) &&  alt_af_reg;
  assign ld_a_bb =   ld_regf && wr_addr[`WR_BB] &&  alt_bnk_reg;
  assign ld_a_cc =   ld_regf && wr_addr[`WR_CC] &&  alt_bnk_reg;
  assign ld_a_dd =   ld_regf && wr_addr[`WR_DD] &&  alt_bnk_reg;
  assign ld_a_ee =   ld_regf && wr_addr[`WR_EE] &&  alt_bnk_reg;
  assign ld_a_hh =   ld_regf && wr_addr[`WR_HH] &&  alt_bnk_reg;
  assign ld_a_ll =   ld_regf && wr_addr[`WR_LL] &&  alt_bnk_reg;
  assign ld_sp   =   ld_regf && wr_addr[`WR_SP];
  assign ld_ixh  =   ld_regf && wr_addr[`WR_IXH];
  assign ld_ixl  =   ld_regf && wr_addr[`WR_IXL];
  assign ld_iyh  =   ld_regf && wr_addr[`WR_IYH];
  assign ld_iyl  =   ld_regf && wr_addr[`WR_IYL];
  assign ld_ii   =   ld_regf && wr_addr[`WR_II];
  assign ld_rr   =   ld_regf && wr_addr[`WR_RR];
  assign ld_tmp  =   ld_regf && wr_addr[`WR_TMP];

  assign af_reg_out = (alt_af_reg)  ? {a_aa_reg, a_ff_reg} : {m_aa_reg, m_ff_reg};
  assign bc_reg_out = bc_long[15:0];
  assign de_reg_out = de_long[15:0];
  assign hl_reg_out = hl_long[15:0];
  assign aa_reg_out = af_reg_out[15:8];
  assign ff_reg_out = af_reg_out[7:0];
  assign carry_bit  = af_reg_out[0];
  assign par_bit    = af_reg_out[2];
  assign sign_bit   = af_reg_out[7];
  assign zero_bit   = af_reg_out[6];
  assign hi_byte    = (wr_addr[`WR_AA] && !wr_addr[`WR_FF]) ||
                      (wr_addr[`WR_BB] && !wr_addr[`WR_CC]) ||
                      (wr_addr[`WR_DD] && !wr_addr[`WR_EE]) ||
                      (wr_addr[`WR_HH] && !wr_addr[`WR_LL]) ||
                      (wr_addr[`WR_IXH]&& !wr_addr[`WR_IXL]) ||
                      (wr_addr[`WR_IYH]&& !wr_addr[`WR_IYL]) ||
                       (wr_addr[`WR_II] && !i16_write) || wr_addr[`WR_RR];

  /*****************************************************************************************/
  /*                                                                                       */
  /* cpu registers                                                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge clearb) begin
    if (!clearb) begin
      m_aa_reg <= 8'h00;
      m_ff_reg <= 8'h00;
      m_bc24_reg[15:8] <= 8'h00;
      m_bc24_reg[7:0] <= 8'h00;
      m_de24_reg[15:8] <= 8'h00;
      m_de24_reg[7:0] <= 8'h00;
      m_hl24_reg[15:8] <= 8'h00;
      m_hl24_reg[7:0] <= 8'h00;
      a_aa_reg <= 8'h00;
      a_ff_reg <= 8'h00;
      a_bc24_reg[15:8] <= 8'h00;
      a_bc24_reg[7:0] <= 8'h00;
      a_de24_reg[15:8] <= 8'h00;
      a_de24_reg[7:0] <= 8'h00;
      a_hl24_reg[15:8] <= 8'h00;
      a_hl24_reg[7:0] <= 8'h00;
      ix24_reg[15:0]   <= 16'h0000;
      iy24_reg[15:0]   <= 16'h0000;
      end
    else if (cpu_ce) begin
      if (mb_read && !alt_af_reg) m_aa_reg <= mbase;
      else if (ld_m_aa) m_aa_reg <= data_bus[15:8];
      if (ld_m_ff) m_ff_reg <= ff_reg_in;
      if (ld_m_bb) m_bc24_reg[15:8] <= data_bus24[15:8];
      if (ld_m_cc) m_bc24_reg[7:0] <= data_bus24[7:0];
      if (ld_m_dd) m_de24_reg[15:8] <= de_write_data24[15:8];
      if (ld_m_ee) m_de24_reg[7:0] <= de_write_data24[7:0];
      if (ld_m_hh) m_hl24_reg[15:8] <= hl_write_data24[15:8];
      if (ld_m_ll) m_hl24_reg[7:0] <= hl_write_data24[7:0];
      if (mb_read && alt_af_reg) a_aa_reg <= mbase;
      else if (ld_a_aa) a_aa_reg <= data_bus[15:8];
      if (ld_a_ff) a_ff_reg <= ff_reg_in;
      if (ld_a_bb) a_bc24_reg[15:8] <= data_bus24[15:8];
      if (ld_a_cc) a_bc24_reg[7:0] <= data_bus24[7:0];
      if (ld_a_dd) a_de24_reg[15:8] <= de_write_data24[15:8];
      if (ld_a_ee) a_de24_reg[7:0] <= de_write_data24[7:0];
      if (ld_a_hh) a_hl24_reg[15:8] <= hl_write_data24[15:8];
      if (ld_a_ll) a_hl24_reg[7:0] <= hl_write_data24[7:0];
      if (ld_ixh)  ix24_reg[15:8] <= data_bus24[15:8];
      if (ld_ixl)  ix24_reg[7:0]  <= data_bus24[7:0];
      if (ld_iyh)  iy24_reg[15:8] <= data_bus24[15:8];
      if (ld_iyl)  iy24_reg[7:0]  <= data_bus24[7:0];
      end
    end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      ii_reg  <= 16'h0000;
      pc_reg  <= 24'h000000;
      rr_reg  <= 8'h00;
      sp_reg  <= 16'h0000;
      spl_reg <= 24'h000000;
      tmp_reg <= 16'h0000;
      end
    else if (cpu_ce) begin
      if (ld_ii) begin
        if (i16_write) ii_reg <= data_bus;
        else ii_reg[7:0] <= data_bus[15:8];
      end
      if (im0_inject && madl_mode && !adl_mode) begin
        pc_reg[23:16] <= mbase;
      end else if (jp_commit) begin
        pc_reg <= {data_long ? (imm_long ? jp_upper : mbase) : mbase,
                   din1_reg, din0_reg};
      end else if (ld_pc) begin
        if (jp_third && state_reg == `sOF2A)
          pc_reg <= {adl_mode ? pc_seq_bank : mbase, pc_inc_low};
        else
          // Keep all upper-byte choices on the PC data path.
          pc_reg <= {pc_bank_write, pc_low_write};
      end
      if (ld_rr)
        rr_reg  <= data_bus[15:8];
`ifdef RREG_EMU
      else
        rr_reg[6:0] <= rr_reg[6:0] + {6'h0, rreg_en && (!dmar_reg || prefix_pending) && !wait_st};
`endif
      if (ld_sp) begin
        if (stack_use_long) begin
          spl_reg[15:0] <= data_bus;
          // v050e9a: the SP step is always +/-1. Reuse the existing
          // stack address boundary detectors and precomputed bank values.
          // The lower 16-bit ALUMATH still writes data_bus as before.
          // Do not feed its late carry16 into SPL's upper-byte write mux:
          // synthesis can turn a conditional self-hold into a CE path.
          if (aluop_reg == `ALUOP_ADD && alub_reg[`AB_SP]) begin
            if (alua_reg == `ALUA_M1)
              spl_reg[23:16] <= spl_low_wrap_dec ? spl_dec_bank : spl_reg[23:16];
            else if (alua_reg == `ALUA_ONE)
              spl_reg[23:16] <= spl_low_wrap_inc ? spl_inc_bank : spl_reg[23:16];
          end else if (stack_page && inst_reg == 8'hf9)
            spl_reg[23:16] <= rr_step_upper; // LD SP,HL/IX/IY
        end else sp_reg <= data_bus;
      end
      // Upper byte arrives before the existing IF1B low-word commit.
      if ((upper_imm_wr && imm_sp_opcode) || (upper_mem_wr && abs_sp_opcode))
        spl_reg[23:16] <= ld_imm_zero ? 8'h00 : data_in;
      // Native IM2 latches the vector byte at INTB while SPL is
      // also committed to SP-1. Legacy IM2 retains its original TMP write.
      if (ctrl_im2 && state_reg == `sINTB && ld_ctrl)
        tmp_reg <= {ii_reg[7:0], data_in};
      else if (ld_tmp) tmp_reg <= (ivec_rd) ? {ii_reg[7:0], data_in} : data_bus;
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* temporary flag                                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  assign ld_tflg = |tflg_ctl && !wait_st;

  always @ (tflg_ctl or alu_one or alu_zero or ff_reg_out or
            block_count_cycle or io_count_cycle or block_bc_last) begin
    casex (tflg_ctl)
      `TFLG_1:  tflg_nxt = alu_one;                        /* blk set if done (next xfr)   */
      `TFLG_Z:  tflg_nxt = (block_count_cycle || io_count_cycle) ? block_bc_last : alu_zero;
      `TFLG_B:  tflg_nxt = alu_zero || !ff_reg_out[2];     /* blk cp set if done or match  */
      default:  tflg_nxt = 1'b0;
      endcase
    end

  always @ (posedge clkc or negedge resetb) begin
    if      (!resetb) tflg_reg <= 1'b0;
    else if (cpu_ce) if (ld_tflg) tflg_reg <= tflg_nxt;
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* data input and data output registers                                                  */
  /*                                                                                       */
  /*****************************************************************************************/
  assign ld_dout_io   = do_ctl[1] && !wait_st;
  assign ld_dout_mem  = do_ctl[2] && !wait_st;

  // N7b2: priority decode the memory write data before gating the byte.
  // Third-byte PEA, CALL/RST and register transfers precede the legacy
  // upper/lower word choice. Preserve overlapping requests exactly.
  wire dout_req_pea = pea24 && !stack_third && state_reg == `sWR1A;
  wire dout_req_pc = (ctrl_push || ctrl_irq) && !mix_frame_push &&
                     !stack_third && state_reg == `sWR1A;
  wire dout_mix_payload = mix_frame_push && state_reg == `sWR1A;
  wire dout_mix_pcu = dout_mix_payload && (mix_push_phase == 2'd0 || mix_push_phase == 2'd3);
  wire dout_mix_pch = dout_mix_payload && mix_push_phase == 2'd1;
  wire dout_mix_pcl = dout_mix_payload && mix_push_phase == 2'd2;
  wire dout_mix_mode = mix_frame_push && state_reg == `sWR2A;
  wire dout_req_mix = dout_mix_payload || dout_mix_mode;
  wire dout_req_rr = (abs_rr_third && state_reg == `sWR2A) ||
                     (stack_push && !mix_frame_push && !stack_third && state_reg == `sWR1A) ||
                     (stack_ex && stack_third && state_reg == `sWR2A);
  wire dout_take_pea = dout_req_pea;
  wire dout_take_pc = !dout_req_pea && dout_req_pc;
  wire dout_take_rr = !dout_req_pea && !dout_req_pc && dout_req_rr;
  wire dout_take_word = !(dout_req_pea || dout_req_pc || dout_req_rr || dout_req_mix);
  wire [7:0] dout_mem_data =
      ({8{dout_take_pea}} & addr_bank_result) |
      ({8{dout_take_pc || dout_mix_pcu}} & pc_reg[23:16]) |
      ({8{dout_mix_pch}} & pc_reg[15:8]) |
      ({8{dout_mix_pcl}} & pc_reg[7:0]) |
      ({8{dout_mix_mode}} & {6'b000000, !mixed_irq || !vector_int,
                             (mixed_irq || im0_mixed) ? mix_irq_origin_adl : adl_mode}) |
      ({8{dout_take_rr}} & abs_rr_store_upper) |
      ({8{dout_take_word && do_ctl[0]}} & data_bus[15:8]) |
      ({8{dout_take_word && !do_ctl[0]}} & data_bus[7:0]);

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      din0_reg     <= 8'h00;
      din1_reg     <= 8'h00;
      dout_io_reg  <= 8'h00;
      dout_mem_reg <= 8'h00;
      end
    else if (cpu_ce) begin
      if (di_ctl[0] && !mix_ret_head) din0_reg <= data_in;
      if (di_ctl[1] && !(jp_third && state_reg == `sOF2B) &&
          !(abs_rr_third && state_reg == `sRD2B) &&
          !stack_read_upper && !im2_vec_upper) din1_reg <= data_in;
      if (ld_dout_io)  dout_io_reg  <= data_bus[7:0];
      if (ld_dout_mem)
        dout_mem_reg <= dout_mem_data;
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* instruction and page registers                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      inst_reg <= 8'h00;
      opcode_class <= 2'b00; // opcode 00 matches neither class
      opcode_pair <= 16'h1111; // opcode 00: one-hot bit 0 of every group
      opcode_prefix <= 4'b0000; // opcode 00 is no Z80 prefix
      op_push_main <= 1'b0;
      op_pop_main <= 1'b0;
      op_push_index <= 1'b0;
      op_pop_index <= 1'b0;
      op_ex_sp <= 1'b0;
      op_lea <= 1'b0;
      op_pea <= 1'b0;
      op_block <= 1'b0;
      op_io_block <= 1'b0;
      op_io_word <= 1'b0;
      op_jpu <= 1'b0;
      op_jpc <= 1'b0;
      op_abs_a <= 1'b0;
      op_ldimm_main <= 1'b0;
      op_ldimm_index <= 1'b0;
      op_width <= 1'b0;
    end else if (cpu_ce && (ld_inst || im0_inject)) begin
      inst_reg <= data_in;
      // N4b: raw prefix type, sampled with inst_reg, also on CB/ED/DD/FD pages.
      // Only CONTROL's page/state context interprets the byte as a prefix.
      opcode_prefix <= {(data_in == 8'hfd), (data_in == 8'hed),
                        (data_in == 8'hdd), (data_in == 8'hcb)};
      // N13a: fold the repeated lower-field and ED repeat-I/O opcode tests
      // into fetch predecode. These are raw byte classes, not ED page flags.
      opcode_class <= {((data_in & 8'hf7) == 8'hb2 ||
                        (data_in & 8'hf7) == 8'hc2),
                       (data_in[2:0] == 3'b010)};
      // Capture on the SAME edge/CE as inst_reg. Never latch page or ADL.
      opcode_pair <= {
        (data_in[7:6] == 2'b11), (data_in[7:6] == 2'b10), (data_in[7:6] == 2'b01), (data_in[7:6] == 2'b00),
        (data_in[5:4] == 2'b11), (data_in[5:4] == 2'b10), (data_in[5:4] == 2'b01), (data_in[5:4] == 2'b00),
        (data_in[3:2] == 2'b11), (data_in[3:2] == 2'b10), (data_in[3:2] == 2'b01), (data_in[3:2] == 2'b00),
        (data_in[1:0] == 2'b11), (data_in[1:0] == 2'b10), (data_in[1:0] == 2'b01), (data_in[1:0] == 2'b00)
      };
      op_push_main <= ((data_in & 8'hcf) == 8'hc5);
      op_pop_main <= ((data_in & 8'hcf) == 8'hc1);
      op_push_index <= (data_in == 8'he5);
      op_pop_index <= (data_in == 8'he1);
      op_ex_sp <= (data_in == 8'he3);
      op_lea <= ((data_in & 8'hce) == 8'h02 || data_in == 8'h54 || data_in == 8'h55);
      op_pea <= (data_in == 8'h65 || data_in == 8'h66);
      op_block <= ((data_in & 8'he6) == 8'ha0);
      op_io_block <= ((data_in & 8'hc6) == 8'h82) ||
                     ((data_in & 8'hc7) == 8'h84) ||
                     ((data_in & 8'hf6) == 8'hc2);
      op_io_word <= ((data_in & 8'hf6) == 8'hc2) ||
                     ((data_in & 8'hd7) == 8'h94);
      op_jpu <= (data_in == 8'hc3);
      op_jpc <= ((data_in & 8'hc7) == 8'hc2);
      op_abs_a <= (data_in == 8'h32 || data_in == 8'h3a);
      op_ldimm_main <= (data_in == 8'h01 || data_in == 8'h11 || data_in == 8'h21 || data_in == 8'h31);
      op_ldimm_index <= (data_in == 8'h21);
      op_width <= (data_in == 8'h40 || data_in == 8'h49 || data_in == 8'h52 || data_in == 8'h5b);
    end
  end

  // N13d: both instruction and page can change independently.
  // Recompute from their effective NEXT values on the same clock edge,
  // including page-only DEC1/DEC2 and IM0 instruction+page injection.
  // Prefix/MADL/ADL and mixed stack phase remain live at use time.
  function [3:0] stack_opcode_decode;
    input [7:0] opcode;
    begin
      stack_opcode_decode = {
        (opcode == 8'hcd || (opcode & 8'hc7) == 8'hc4),
        ((opcode & 8'hc7) == 8'hc7),
        (opcode == 8'hc9 || (opcode & 8'hc7) == 8'hc0),
        ((opcode & 8'hf7) == 8'h45)
      };
    end
  endfunction

  // N13d1: the two transfer families have disjoint byte/page classes.
  // Use decode-before-select, as for the N13d control-transfer classes.
  function [7:0] rr_opcode_decode;
    input [7:0] opcode;
    begin
      rr_opcode_decode = {
        (opcode == 8'h22 || opcode == 8'h2a),
        ((opcode & 8'hc7) == 8'h43),
        (((opcode & 8'hc7) == 8'h07 && opcode[5:4] != 2'b11) ||
          opcode == 8'h37 || opcode == 8'h3e || opcode == 8'h3f),
        (opcode == 8'h36),
        (opcode == 8'h31),
        opcode[3],
        (opcode == 8'h31 || opcode == 8'h3e),
        opcode[0]
      };
    end
  endfunction

  wire stack_inst_load = ld_inst || im0_inject;
  wire stack_page_load = (ld_page || im0_inject) && ld_ctrl;
  wire [3:0] stack_opcode_next = stack_inst_load ?
      stack_opcode_decode(data_in) : stack_opcode_decode(inst_reg);
  wire stack_main_next = stack_page_load ? (page_sel == `MAIN_PG) : page_is_main;
  wire stack_ed_next = stack_page_load ? (page_sel == `ED_PAGE) : page_is_ed;

  // The LD flags use exactly the same independent instruction/page
  // update enables, including page-only DEC1/DEC2 and IM0 injection.
  wire [7:0] rr_opcode_next = stack_inst_load ?
      rr_opcode_decode(data_in) : rr_opcode_decode(inst_reg);
  wire rr_index_next = stack_page_load ?
      ((page_sel == `DD_PAGE) || (page_sel == `FD_PAGE)) : page_is_index;
  wire rr_page_lsb_next = stack_page_load ? page_sel[0] : page_reg[0];
  wire rr_abs_next = ((stack_main_next || rr_index_next) && rr_opcode_next[7]) ||
                     (stack_ed_next && rr_opcode_next[6]);
  wire rr_ind_next = (stack_ed_next || rr_index_next) &&
      (rr_opcode_next[5] || (rr_index_next ? rr_opcode_next[3] : rr_opcode_next[4]));

  always @(posedge clkc or negedge resetb) begin
    if (!resetb) begin
      op_call_main <= 1'b0;
      op_rst_main <= 1'b0;
      op_ret_any <= 1'b0;
      op_iret_ed <= 1'b0;
      op_abs_rr <= 1'b0;
      op_ind_rr <= 1'b0;
      op_rr_read <= 1'b0;
      op_rr_write <= 1'b0;
      // Reset: MAIN page, instruction 00, legacy !inst_reg[0] = 1.
      op_ind_to_iy <= 1'b1;
    end else if (cpu_ce && (stack_inst_load || stack_page_load)) begin
      op_call_main <= stack_main_next && stack_opcode_next[3];
      op_rst_main <= stack_main_next && stack_opcode_next[2];
      op_ret_any <= (stack_main_next && stack_opcode_next[1]) ||
                    (stack_ed_next && stack_opcode_next[0]);
      op_iret_ed <= stack_ed_next && stack_opcode_next[0];
      op_abs_rr <= rr_abs_next;
      op_ind_rr <= rr_ind_next;
      op_rr_read <= (rr_abs_next && rr_opcode_next[2]) ||
                    (rr_ind_next && !rr_opcode_next[2]);
      op_rr_write <= (rr_abs_next && !rr_opcode_next[2]) ||
                     (rr_ind_next && rr_opcode_next[2]);
      op_ind_to_iy <= rr_index_next ?
          (rr_page_lsb_next ^ rr_opcode_next[1]) : !rr_opcode_next[0];
    end
  end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      page_reg        <= `MAIN_PG;
      page_is_main    <= 1'b1;
      page_is_ed      <= 1'b0;
      page_is_intr    <= 1'b0;
      page_is_dd      <= 1'b0;
      page_is_fd      <= 1'b0;
      page_is_cb      <= 1'b0;
      page_is_index   <= 1'b0;
      page_is_indexcb <= 1'b0;
    end else if (cpu_ce && (ld_page || im0_inject) && ld_ctrl) begin
      page_reg        <= page_sel;
      page_is_main    <= (page_sel == `MAIN_PG);
      page_is_ed      <= (page_sel == `ED_PAGE);
      page_is_intr    <= (page_sel == `INTR_PG);
      page_is_dd      <= (page_sel == `DD_PAGE);
      page_is_fd      <= (page_sel == `FD_PAGE);
      page_is_cb      <= (page_sel == `CB_PAGE);
      page_is_index   <= (page_sel == `DD_PAGE) || (page_sel == `FD_PAGE);
      page_is_indexcb <= (page_sel == `DDCB_PG) || (page_sel == `FDCB_PG);
    end
  end

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu control pipeline registers                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (aluop_sel) begin
    case (aluop_sel) //synopsys parallel_case
      `ALUOP_DAA:  daa_sel = 1'b1;
      default:     daa_sel = 1'b0;
      endcase
    end

  always @ (aluop_sel) begin
    case (aluop_sel) //synopsys parallel_case
      `ALUOP_BDEC: decr_sel = 1'b1;
      default:     decr_sel = 1'b0;
      endcase
    end

  always @ (aluop_sel) begin
    case (aluop_sel) //synopsys parallel_case
      `ALUOP_ADC,
      `ALUOP_ADD,
      `ALUOP_PASS,
      `ALUOP_SBC,
      `ALUOP_SUB:  word_sel = 1'b1;
      default:     word_sel = 1'b0;
      endcase
    end

  always @ (posedge clkc or negedge resetb) begin
    if (!resetb) begin
      addsel_reg <= `ADD_RSTVAL;
      alua_reg   <= `ALUA_RSTVAL;
      alub_reg   <= `ALUB_RSTVAL;
      aluop_reg  <= `ALUOP_RSTVAL;
      daa_op     <= 1'b0;
      decr_op    <= 1'b0;
      word_op    <= 1'b0;
      end
    else if (cpu_ce) if (ld_ctrl) begin
      addsel_reg <= add_sel;
      alua_reg   <= alua_sel;
      alub_reg   <= alub_sel;
      aluop_reg  <= aluop_sel;
      daa_op     <= daa_sel;
      decr_op    <= decr_sel;
      word_op    <= word_sel || (state_reg == `sDEC2 && i16_read);
      end
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* bit manipulation constant generator                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  assign bit7     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b111);
  assign bit6     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b110);
  assign bit5     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b101);
  assign bit4     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b100);
  assign bit3     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b011);
  assign bit2     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b010);
  assign bit1     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b001);
  assign bit0     = (inst_reg[7] && !inst_reg[6]) ^ (inst_reg[5:3] == 3'b000);
  assign bit_mask = {bit7, bit6, bit5, bit4, bit3, bit2, bit1, bit0};

  /*****************************************************************************************/
  /*                                                                                       */
  /* decimal adjust accumulator constant generator                                         */
  /*                                                                                       */
  /*****************************************************************************************/
  assign daa_l1 = !ff_reg_out[1] && !ff_reg_out[4] &&
                  (!aa_reg_out[3] || (aa_reg_out[3] && !aa_reg_out[2] && !aa_reg_out[1]));
  assign daa_l2 = !ff_reg_out[1] && !ff_reg_out[4] &&
                  (aa_reg_out[3] && (aa_reg_out[2] || aa_reg_out[1]));
  assign daa_l3 = !ff_reg_out[1] &&  ff_reg_out[4] && (!aa_reg_out[3] && !aa_reg_out[2]);
  assign daa_l4 =  ff_reg_out[1] && !ff_reg_out[4] &&
                  (!aa_reg_out[3] || (aa_reg_out[3] && !aa_reg_out[2] && !aa_reg_out[1]));
  assign daa_l5 =  ff_reg_out[1] &&  ff_reg_out[4] &&
                  ((!aa_reg_out[3] && aa_reg_out[2] && aa_reg_out[1]) || aa_reg_out[3]);
  assign daa_h1 = !ff_reg_out[0] && (aa_reg_out[7] && (aa_reg_out[6] || aa_reg_out[5]));
  assign daa_h2 =  ff_reg_out[0] &&
                  (!aa_reg_out[7] && !aa_reg_out[6] && (!aa_reg_out[5] || !aa_reg_out[4]));
  assign daa_h3 = !ff_reg_out[0] &&
                  (aa_reg_out[7] && (aa_reg_out[6] || aa_reg_out[5] || aa_reg_out[4]));
  assign daa_h4 =  ff_reg_out[0] && (!aa_reg_out[7] && !aa_reg_out[6]);
  assign daa_h5 =  ff_reg_out[0] &&
                  ((aa_reg_out[6] && aa_reg_out[5] && aa_reg_out[4]) || aa_reg_out[7]);
  assign daa_h6 = !ff_reg_out[0] &&
                  ((!aa_reg_out[6] && !aa_reg_out[5] && !aa_reg_out[4]) || !aa_reg_out[7]);
  assign daa_h7 =  ff_reg_out[0] && ((aa_reg_out[6] && aa_reg_out[5]) || aa_reg_out[7]);

  assign daa1   = daa_l2 || daa_l3 || daa_l5;
  assign daa2   = daa_l2 || daa_l3;
  assign daa3   = daa_l5;
  assign daa4   = daa_l5 && (daa_h6 || daa_h7);
  assign daa5   = (daa_l1 && (daa_h1 || daa_h2)) || (daa_l2 && (daa_h2 || daa_h3)) ||
                  (daa_l3 && (daa_h1 || daa_h4)) || (daa_l4 && daa_h5) ||
                  (daa_l5 && daa_h6);
  assign daa6   = (daa_l1 && (daa_h1 || daa_h2)) || (daa_l2 && (daa_h2 || daa_h3)) ||
                  (daa_l3 && (daa_h1 || daa_h4)) || (daa_l5 && daa_h6);
  assign daa7   = (daa_l4 && daa_h5) || (daa_l5 && (daa_h6 || daa_h7));

  assign daa_out   = {daa7, daa6, daa5, daa4, daa3, daa2, daa1, 1'b0};
  assign carry_daa = (daa_l1 && (daa_h1 || daa_h2)) || (daa_l2 && (daa_h2 || daa_h3)) ||
                     (daa_l3 && (daa_h1 || daa_h4)) || (daa_l4 && daa_h5) ||
                     (daa_l5 && daa_h7);

  /*****************************************************************************************/
  /*                                                                                       */
  /* interrupt/restart address generator                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  assign rst_addr = {2'b00, inst_reg[5:3], 3'b000};

  always @ (nmi_reg or imd2_reg or imd1_reg or din0_reg or din1_reg) begin
    casex ({nmi_reg, imd2_reg, imd1_reg})
      3'b001:  int_addr = 16'h0038;
      3'b010:  int_addr = {din1_reg, din0_reg};
      3'b1xx:  int_addr = 16'h0066;
      default: int_addr = 16'h0000;
      endcase
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu input selects                                                                     */
  /*                                                                                       */
  /*****************************************************************************************/
  aluamux AMUX ( .adda_in(adda_full), .alua_in(alua_full), .alua_reg(alua_reg),
                 .aa_reg_out(aa_reg_out), .bit_mask(bit_mask), .daa_out(daa_out),
                 .hl_reg_out(hl_long), .ii_reg(ii_reg), .int_addr(int_addr),
                 .ix_reg(ix_long), .iy_reg(iy_long), .pc_reg(pc_reg[15:0]), .rr_reg(rr_reg),
                 .rst_addr(rst_addr), .tmp_reg(tmp_reg) );

  alubmux BMUX ( .addb_in(addb_full), .alub_in(alub_full), .alub_reg(alub_reg),
                 .af_reg_out(af_reg_out), .bc_reg_out(bc_long), .de_reg_out(de_long),
                 .din0_reg(din0_reg), .din1_reg(din1_reg), .hl_reg_out(hl_long),
                 .ix_reg(ix_long), .iy_reg(iy_long), .pc_reg(pc_reg), .sp_reg({spl_reg[23:16], sp_active}),
                 .tmp_reg(tmp_reg) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* function units                                                                        */
  /*                                                                                       */
  /*****************************************************************************************/
  alu_log  ALULOG  ( .logic_c(logic_c), .logic_hc(logic_hc), .logic_out(logic_out),
                     .alua_in(alua_in), .alub_in(alub_in), .aluop_reg(aluop_reg[`AOP_IDX:0]),
                     .carry_bit(carry_bit) );

  assign adder_out = adder_full[15:0];
  alu_math ALUMATH ( .carry16(carry16), .carry24(carry24), .adder_c(adder_c),
                     .adder_hc(adder_hc), .adder_out(adder_full), .adder_ov(adder_ov),
                     .alua_in(alua_full), .alub_in(alub_full),
                     .aluop_reg(aluop_reg[`AOP_IDX:0]), .carry_bit(carry_bit),
                     .carry_daa(carry_daa), .daa_op(daa_op), .word_op(word_op) );

  alu_shft ALUSHFT ( .shft_c(shft_c), .shft_out(shft_out), .alub_in(alub_in[7:0]),
                     .aluop_reg(aluop_reg[`AOP_IDX:0]), .carry_bit(carry_bit) );
  // N11d1: MLT uses only the low word of BC/DE/HL or the
  // width-selected SP. The registered one-hot B selects already
  // identify the operand. Do not route the mixed CALL/RET stack
  // selector or the general B mux/byte replicator through the DSP.
  wire [15:0] mlt_operand =
      ({16{alub_reg[`AB_BC]}} & bc_reg_out) |
      ({16{alub_reg[`AB_DE]}} & de_reg_out) |
      ({16{alub_reg[`AB_HL]}} & hl_reg_out) |
      ({16{alub_reg[`AB_SP] && !data_long}} & sp_reg) |
      ({16{alub_reg[`AB_SP] &&  data_long}} & spl_reg[15:0]);
  wire [15:0] mult_out = mlt_operand[15:8] * mlt_operand[7:0];
  aluout   ALUOUT  ( .cry_nxt(cry_nxt), .data_bus(data_bus24), .hcar_nxt(hcar_nxt),
                     .one_nxt(one_nxt), .par_nxt(par_nxt), .sign_nxt(sign_nxt),
                     .zero_nxt(zero_nxt), .adder_c(adder_c), .adder_hc(adder_hc),
                     .adder_out(adder_full),
                     .upper_src_arith(upper_src_arith), .upper_src_lea(upper_src_lea),
                     .upper_src_ex(upper_src_ex), .upper_src_mem(upper_src_mem),
                     .lea_upper(addr_bank_result), .ex_upper(stack_ex_upper), .mem_upper(data_in),
                     .hi_byte(hi_byte), .logic_c(logic_c),
                     .logic_hc(logic_hc), .logic_out(logic_out), .shft_c(shft_c),
                     .shft_out(shft_out), .mult_out(mult_out), .unit_sel(aluop_reg[7:6]), .word_op(word_op) );

  /*****************************************************************************************/
  /*                                                                                       */
  /* flag generation                                                                       */
  /*                                                                                       */
  /*****************************************************************************************/
  assign alu_carry = decr_op ^ cry_nxt;
  assign alu_hcar  = (hflg_ctl[1]) ? hflg_ctl[0] : (decr_op ^ hcar_nxt);
  // The extended I/O forms in the old table request N=1 at IF1B.
  // In ADL/width-prefixed execution, use the transferred byte's MSB.
  // Keep unprefixed Z80 behavior exactly as before.
  wire io_neg_data = page_is_ed && op_io_block && (adl_mode || prefix_valid) &&
                     (state_reg == `sIF1B) && (nflg_ctl == `NFLG_1);
  assign alu_neg   = io_neg_data ? din0_reg[7] :
                     ((nflg_ctl[1]) ? nflg_ctl[0] : sign_nxt);
  assign alu_one   = one_nxt;
  assign alu_sign  = sign_nxt;
  assign alu_zero  = zero_nxt;

  always @ (pflg_ctl or adder_ov or ief2_reg or par_nxt or zero_nxt or
            block_count_cycle or block_bc_last) begin
    case (pflg_ctl)
      `PFLG_V: alu_ovflo = adder_ov;
      `PFLG_1: alu_ovflo = 1'b1;
      `PFLG_P: alu_ovflo = par_nxt;
      `PFLG_B: alu_ovflo = block_count_cycle ? !block_bc_last : !zero_nxt;
      `PFLG_F: alu_ovflo = ief2_reg;
      default: alu_ovflo = 1'b0;
      endcase
    end

  assign new_flags[7] = (sflg_en) ? (rr_math_wr ? rr_math_result[7] : alu_sign) : ff_reg_out[7];
  assign new_flags[6] = (zflg_en) ?
                         (io_count_cycle ? block_bc_last :
                          (rr_math_wr ? rr_math_zero : alu_zero)) : ff_reg_out[6];
  assign new_flags[5] =                           ff_reg_out[5];
  assign new_flags[4] = (|hflg_ctl) ? alu_hcar  : ff_reg_out[4];
  assign new_flags[3] =                           ff_reg_out[3];
  assign new_flags[2] = (|pflg_ctl) ?
                         ((rr_math_wr && pflg_ctl == `PFLG_V) ? rr_math_overflow : alu_ovflo) :
                         ff_reg_out[2];
  assign new_flags[1] = (|nflg_ctl) ? alu_neg   : ff_reg_out[1];
  assign new_flags[0] = (cflg_en) ? (rr_math_wr ? rr_math_carry : alu_carry) : ff_reg_out[0];

  /*****************************************************************************************/
  /*                                                                                       */
  /* address alu                                                                           */
  /*                                                                                       */
  /*****************************************************************************************/
  // N7: the original ADD/ADS address paths now share one native
  // 24-bit addition. Select the signed byte before the carry chain.
  // Legacy ADD/BADD/ADS low-word and APAS/PASS results are identical.
  wire addr_signed = (aluop_reg == `ALUOP_ADS);
  wire addr_add = (aluop_reg == `ALUOP_ADD) || (aluop_reg == `ALUOP_BADD);
  wire [23:0] addr_b_operand = addr_signed ?
                         {{16{addb_full[7]}}, addb_full[7:0]} : addb_full;
  assign addr_sum = adda_full + addr_b_operand;
  // N7b1: one-hot selection of the shared address adder or a pass
  // operand. Other binary ALU opcodes keep the B-pass default.
  wire addr_take_sum = addr_add || addr_signed;
  wire addr_take_a = !addr_take_sum && (aluop_reg == `ALUOP_APAS);
  wire addr_take_b = !addr_take_sum && (aluop_reg != `ALUOP_APAS);
  assign addr_alu_full =
      ({24{addr_take_sum}} & addr_sum) |
      ({24{addr_take_a}} & adda_full) |
      ({24{addr_take_b}} & addb_full);

  assign addr_alu8 = (addsel_reg[`AD_ALU8]) ? {8'h00, adda_out[7:0]}   : 16'h0000;
  // Block PCO has ADD_ALU in the legacy control table. Gate the
  // arithmetic result off at the mux select, and use the same saved
  // low PC as writeback. Remaining address lanes stay unchanged.
  assign addr_alu = ({16{addsel_reg[`AD_ALU] && !block_pc_rewind}} & adda_out) |
                    ({16{block_pc_rewind}} & restart_pc[15:0]);
  assign addr_hl  = (addsel_reg[`AD_HL])  ? hl_reg_out : 16'h0000;
  assign addr_pc  = (addsel_reg[`AD_PC])  ? pc_reg[15:0] : 16'h0000;
  assign addr_sp  = (addsel_reg[`AD_SP])  ? sp_active  : 16'h0000;

  // ADR1 selects ALU/DIN; ADR2 issues the absolute memory transaction.
  // Never apply the operand bank to instruction fetch or other ALU addresses.
  // N12a2: absolute A transfer width selects the addressing bank.
  // Keep immediate fetch width independent (abs_mem24 is unchanged).
  // Short: MBASE fallback; long: jp_upper when imm_long, else bank 00.
  wire abs_mem_addr = data_long && page_is_main && op_abs_a &&
                      (addr_st_adr2) && addsel_reg[`AD_ALU];
  // v050e5: the LD r,(HL) / LD (HL),r opcode families share the
  // existing ADR2 address path. Exactly one register field must be
  // memory (110), excluding HALT (76h) and register-only transfers.
  wire ld_mem_r = (inst_reg[7:6] == 2'b01) &&
                  ((inst_reg[5:3] == 3'b110) ^ (inst_reg[2:0] == 3'b110));
  wire ld_mem_n = (inst_reg == 8'h36);
  // v050e8: the byte ALU stays 8 bits; only the operand address expands.
  wire alu_mem_r = (inst_reg[7:6] == 2'b10) && (inst_reg[2:0] == 3'b110);
  wire incdec_mem_r = (inst_reg[7:1] == 7'b0011010); // 34 / 35
  wire cb_mem_r = (inst_reg[2:0] == 3'b110);
  wire cb_rmw = cb_mem_r && (inst_reg[7:6] != 2'b01); // BIT is read-only
  wire rrd_rld = (inst_reg == 8'h67 || inst_reg == 8'h6f);
  wire index_page = (page_is_index);
  wire index_cb_page = (page_is_indexcb);
  wire indirect24 = data_long && (page_is_main) &&
                    (addr_st_adr2);
  // LD (HL),n launches its write in OF1B, not ADR2.
  wire indirect_hl = data_long && addsel_reg[`AD_HL] &&
                     (((addr_st_adr2) &&
                       (((page_is_main) &&
                         (ld_mem_r || alu_mem_r || incdec_mem_r)) ||
                        ((page_is_cb) && cb_mem_r) ||
                        ((page_is_ed) && (rrd_rld || inst_reg == 8'h34 || op_io_block)))) ||
                      ((page_is_main) &&
                       (addr_st_of1b) && ld_mem_n));
  wire indirect_bc = indirect24 && addsel_reg[`AD_ALU] &&
                     (inst_reg == 8'h02 || inst_reg == 8'h0a);
  wire indirect_de = indirect24 && addsel_reg[`AD_ALU] &&
                     (inst_reg == 8'h12 || inst_reg == 8'h1a);
  // Reuse the signed displacement adder for byte LD and ALU accesses.
  // DD/FD 36h launches the write in OF2B, after d and n.
  // DD/FD CB d op launches the read in IF3B, when the final opcode is
  // being latched (inst_reg still holds CB before this edge).
  wire indexed24 = data_long &&
                   addsel_reg[`AD_ALU] && (aluop_reg == `ALUOP_ADS) &&
                   ((index_page &&
                     (((addr_st_adr2) &&
                       (ld_mem_r || alu_mem_r || incdec_mem_r)) ||
                      ((addr_st_of2b) && ld_mem_n))) ||
                    (index_cb_page && (addr_st_if3b)));
  // The EXTINT address register holds the original read address across
  // RD2A (TRAN_RSTVAL). At RD2B the existing RMW microsequence issues a
  // write to the same low word (HL or TMP); reuse its latched high byte.
  // This adds no address state or register. BIT and normal reads must
  // not select it when RD2B launches the following instruction fetch.
  wire rmw_hl = addsel_reg[`AD_HL] &&
                (((page_is_main) && incdec_mem_r) ||
                 ((page_is_cb) && cb_rmw) ||
                 ((page_is_ed) && rrd_rld));
  wire rmw_index = addsel_reg[`AD_ALU] &&
                   ((index_page && incdec_mem_r) ||
                    (index_cb_page && cb_rmw));
  wire rmw_bank24 = data_long && (addr_st_rd2b) &&
                    (rmw_hl || rmw_index);
  // Signed displacement upper-byte fallback (N7 boundary check).
  // N7b retains the exact old result for all selector combinations
  // on the relevant instruction class.
  wire [7:0] index_upper = alua_reg[`AA_IY] ? iy_long[23:16] : ix_long[23:16];
  wire addr_carry8 = addr_sum[8] ^ adda_full[8] ^ addr_b_operand[8];
  wire index_wrap = addb_in[7] ? (!(|adda_in[15:8]) && !addr_carry8) :
                                ((&adda_in[15:8]) && addr_carry8);
  wire index_native_addr = addr_signed &&
                          ((alua_reg == `ALUA_IX) || (alua_reg == `ALUA_IY));
  // N10: block_addr_class adds ED block I/O (HL only) to memory-block addressing.
  // Index-memory/indirect-register banks are DD/FD/DDCB/FDCB;
  // ED LEA/PEA opcode masks are disjoint from ED block. All three
  // opcode flags are latched together and reset together.
  // Thus one bank result serves the block and index/LEA/PEA consumers.
  // Keep precomputed +/-1 parallel to the wrap decision (as in N7).
  wire [7:0] addr_bank_base = block_addr_class ? rr_step_upper : index_upper;
  wire addr_bank_dec = block_addr_class ? alua_reg[`AA_M1] : addb_in[7];
  wire addr_bank_wrap = block_addr_class ? (aluop_reg == `ALUOP_ADD && block_wrap) : index_wrap;
  wire addr_bank_native = block_addr_class ? block_native_addr : index_native_addr;
  wire [7:0] addr_bank_adjusted = addr_bank_base + (addr_bank_dec ? 8'hff : 8'h01);
  // N7b1: native sum has priority over the shared boundary fallback.
  // Select the data in parallel; leave the +/-1 carry chain unchanged.
  wire addr_bank_take_native = addr_bank_native;
  wire addr_bank_take_wrap = !addr_bank_native && addr_bank_wrap;
  wire addr_bank_take_base = !addr_bank_native && !addr_bank_wrap;
  assign addr_bank_result =
      ({8{addr_bank_take_native}} & addr_sum[23:16]) |
      ({8{addr_bank_take_wrap}} & addr_bank_adjusted) |
      ({8{addr_bank_take_base}} & addr_bank_base);
  // First two bytes use the existing ADR2 and RD1B/WR1B address ALU.
  // The third launches at RD2B/WR2B while preserving the original PC path.
  // Only long data operations carry across 64 KiB.
  wire abs_rr_first = abs_rr_opcode && (data_long || imm_long) &&
                      (addr_st_adr2);
  wire abs_rr_second = abs_rr_opcode && (data_long || imm_long) &&
                       ((addr_st_rd1b) || (addr_st_wr1b));
  wire ind_rr_first = ind_rr_opcode && addr_st_adr2;
  wire ind_rr_second = ind_rr_opcode &&
                        (addr_st_rd1b || addr_st_wr1b);
  wire [15:0] rr_xfer_base_low = ind_rr_opcode && !ind_rr_index ? hl_reg_out : tmp_reg;
  // EXTINT retains the previous transaction's bank. Byte 1 crosses if
  // base=FFFF; byte 2 crosses if base=FFFE. No extra bank register.
  wire ind_rr_cross = abs_rr_loop ? rr_xfer_base_low == 16'hfffe : (&rr_xfer_base_low);
  wire [7:0] abs_rr_base = data_long ? (imm_long ? jp_upper : 8'h00) : mbase;
  // +1 crosses at FFFF only; +2 crosses at FFFE and FFFF.
  // Precompute the bank update in parallel with the low-address adder.
  wire abs_rr_wrap = (&tmp_reg[15:1]) &&
                     (abs_rr_loop || (abs_rr_second && tmp_reg[0]));
  wire [7:0] rr_xfer_bank_base = ind_rr_opcode ? mem_addr_bank : abs_rr_base;
  wire rr_xfer_bank_step = ind_rr_opcode ? ind_rr_cross : (data_long && abs_rr_wrap);
  wire [7:0] rr_xfer_inc_bank = rr_xfer_bank_base + 8'd1;
  wire [7:0] rr_xfer_bank = rr_xfer_bank_step ? rr_xfer_inc_bank : rr_xfer_bank_base;
  // Stack address bank selection at transaction launch. The existing
  // address ALU generates SP, SP-1 or SP+1 for the first two byte cycles.
  // EX leaves SP unchanged; its added read/write use SP+2.
  wire stack_push_addr = stack_push &&
                         (addr_st_adr2 || addr_st_wr1b ||
                          (ctrl_irq && addr_st_intb) ||
                          (ctrl_call && (!imm_long || jp_third) && addr_st_of2b &&
                           addsel_reg[`AD_ALU]));
  wire stack_pop_base = stack_pop && addr_st_adr2;
  wire stack_ex_base = stack_ex &&
                       (addr_st_adr2 ||
                        (addr_st_rd2b && !stack_loop));
  wire stack_plus1_addr = ((stack_pop || stack_ex) && addr_st_rd1b) ||
                          (stack_ex && addr_st_wr1b) ||
                          (stack_pop && stack_loop);
  wire stack_plus2_addr = stack_ex && stack_loop;
  // N5: both third-byte launch paths use a single +2 low-word adder.
  // Preserve abs_rr_loop priority, even if both selects are asserted.
  // Bank selection/boundary detection remains parallel and unchanged.
  // Vector reads use TMP[15:0] as their base, including the third
  // byte at TMP+2. Share the existing +2 low-word incrementer.
  wire [15:0] addr_plus2_base = (abs_rr_loop || im2_vec_loop) ?
                               rr_xfer_base_low : spl_reg[15:0];
  wire [15:0] addr_plus2 = addr_plus2_base + 16'd2;
  wire im2_vec_launch = ctrl_im2 &&
                        (addr_st_adr2 || addr_st_rd1b || im2_vec_loop);
  // First read: {I[15:0], D[7:0]}. Byte 1/2 carry across 64KiB
  // and wrap 24 bits exactly like other native memory operations.
  wire im2_vec_wrap = (&tmp_reg[15:1]) &&
                         (im2_vec_loop || (addr_st_rd1b && tmp_reg[0]));
  wire [7:0] im2_vec_bank_plus1 = ii_reg[15:8] + 8'd1;
  wire [7:0] im2_vec_bank = im2_vec_wrap ? im2_vec_bank_plus1 : ii_reg[15:8];
  wire stack_addr24 = stack_push_addr || stack_pop_base || stack_ex_base ||
                      stack_plus1_addr || stack_plus2_addr;
  wire [7:0] stack_addr_bank =
      ((mixed_push || mixed_ret) && !stack_use_long) ? mbase :
      (stack_push_addr && spl_low_wrap_dec) ? spl_dec_bank :
      ((stack_plus1_addr && spl_low_wrap_inc) ||
       (stack_plus2_addr && (&spl_reg[15:1]))) ? spl_inc_bank :
      spl_reg[23:16];
  // The block address ALU already selects old HL/DE with PASS or
  // next HL/DE with ADD. Use its registered B selector and the same
  // upper data candidate; do not apply the block bank to PC fetches.
  // I/O address BC/C must not take the HL bank. On input this
  // qualifies RD1B/RD2B; on output ADR2 and the continuing WR1B/WR2B.
  // PASS uses the old HL bank; ADD uses the same native +/-1 adder.
  wire block_addr24 = addsel_reg[`AD_ALU] &&
                      ((block_addr_class && alub_reg[`AB_HL]) ||
                       (block24 && alub_reg[`AB_DE]));
  // v050e12a: priority only on the one-bit controls, not on each
  // of the eight data bits. A lower-priority request is masked even
  // if an earlier request is also true. Group repeated source bytes.
  wire [15:0] bank_req = {
      im2_vec_launch, block_pc_target, block_addr24, ind_rr_first, ind_rr_second,
      (abs_rr_first || abs_rr_second), stack_addr24, ctrl_target,
      (ctrl_indirect && addr_st_pco), (adl_mode && addsel_reg[`AD_PC]),
      abs_mem_addr, indirect_hl, indirect_bc, indirect_de, indexed24, rmw_bank24};
  // N13b: states that cannot coexist need no mutual priority gate.
  // Preserve the original high-to-low priority for every overlapping
  // state set (including all requests not constrained by state).
  // Each mask is derived conservatively from the request equations;
  // check_native_n13b.py exhaustively verifies the legal-state domain.
  wire [15:0] bank_take;
  assign bank_take[15] = bank_req[15];
  assign bank_take[14] = bank_req[14] && !(|(bank_req & 16'h8000));
  assign bank_take[13] = bank_req[13] && !(|(bank_req & 16'hc000));
  assign bank_take[12] = bank_req[12] && !(|(bank_req & 16'he000));
  assign bank_take[11] = bank_req[11] && !(|(bank_req & 16'he000));
  assign bank_take[10] = bank_req[10] && !(|(bank_req & 16'hf800));
  assign bank_take[9] = bank_req[9] && !(|(bank_req & 16'hfc00));
  assign bank_take[8] = bank_req[8] && !(|(bank_req & 16'h6200));
  assign bank_take[7] = bank_req[7] && !(|(bank_req & 16'h6100));
  assign bank_take[6] = bank_req[6] && !(|(bank_req & 16'hff80));
  assign bank_take[5] = bank_req[5] && !(|(bank_req & 16'hf640));
  assign bank_take[4] = bank_req[4] && !(|(bank_req & 16'hf660));
  assign bank_take[3] = bank_req[3] && !(|(bank_req & 16'hf670));
  assign bank_take[2] = bank_req[2] && !(|(bank_req & 16'hf678));
  assign bank_take[1] = bank_req[1] && !(|(bank_req & 16'hf67c));
  assign bank_take[0] = bank_req[0] && !(|(bank_req & 16'he240));
  wire [7:0] addr_upper =
      ({8{bank_take[15]}} & im2_vec_bank) |
      ({8{bank_take[14]}} & block_pc_bank) |
      ({8{bank_take[13] || (bank_take[12] && ind_rr_index) || bank_take[1]}} & addr_bank_result) |
      ({8{(bank_take[12] && !ind_rr_index) || bank_take[4]}} & hl_long[23:16]) |
      ({8{bank_take[11] || bank_take[10]}} & rr_xfer_bank) |
      ({8{bank_take[9]}} & stack_addr_bank) |
      ({8{bank_take[8]}} & ctrl_target_bank) |
      ({8{bank_take[7]}} & ctrl_indirect_bank) |
      ({8{bank_take[6]}} & pc_reg[23:16]) |
      ({8{bank_take[5] && imm_long}} & jp_upper) |
      ({8{bank_take[3]}} & bc_long[23:16]) |
      ({8{bank_take[2]}} & de_long[23:16]) |
      ({8{bank_take[0]}} & mem_addr_bank) |
      ({8{!(|bank_req)}} & mbase);
  // N7b1: decode the launch override priority before the address bus.
  // Share identical bank/+2 terms instead of cascading 24-bit muxes.
  wire launch_take_rr = abs_rr_loop;
  wire launch_take_ex = !abs_rr_loop && stack_plus2_addr;
  wire launch_take_pop = !abs_rr_loop && !stack_plus2_addr &&
                        stack_pop && stack_loop;
  wire launch_take_normal = !abs_rr_loop && !stack_plus2_addr &&
                            !(stack_pop && stack_loop);
  assign addr_reg_in[23:16] =
      ({8{launch_take_rr}} & rr_xfer_bank) |
      ({8{launch_take_ex || launch_take_pop}} & stack_addr_bank) |
      ({8{launch_take_normal}} & addr_upper);
  assign addr_reg_in[15:0] =
      ({16{launch_take_rr || launch_take_ex || im2_vec_loop}} & addr_plus2) |
      ({16{launch_take_pop}} & adda_out) |
      ({16{launch_take_normal && !im2_vec_loop}} &
       (addr_alu8 | addr_alu | addr_hl | addr_pc | addr_sp));

  endmodule












