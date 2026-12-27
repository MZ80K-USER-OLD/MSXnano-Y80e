/*******************************************************************************************/
/**                                                                                       **/
/** COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED          **/
/**                                                                                       **/
/** alu b input multiplexer module                                    Rev 0.0  07/24/2011 **/
/**                                                                                       **/
/*******************************************************************************************/
module alubmux (addb_in, alub_in, alub_reg, af_reg_out, bc_reg_out, de_reg_out, din0_reg,
                din1_reg, hl_reg_out, ix_reg, iy_reg, pc_reg, sp_reg, tmp_reg);

  input   [7:0] din0_reg;      /* data input 0 register                                    */
  input   [7:0] din1_reg;      /* data input 1 register                                    */
  input  [15:0] af_reg_out;    /* af register output                                       */
  input  [23:0] bc_reg_out;    /* bc register output                                       */
  input  [23:0] de_reg_out;    /* de register output                                       */
  input  [23:0] hl_reg_out;    /* hl register output                                       */
  input  [23:0] ix_reg;        /* ix register output                                       */
  input  [23:0] iy_reg;        /* iy register output                                       */
  input  [23:0] pc_reg;        /* pc register output                                       */
  input  [23:0] sp_reg;        /* sp register output                                       */
  input  [15:0] tmp_reg;       /* temporary register output                                */
  input  [`ALUB_IDX:0] alub_reg;   /* pipelined alu input b mux control                    */
  output [23:0] addb_in;       /* address alu b input bus                                  */
  output [23:0] alub_in;       /* alu b input bus                                          */

  // N9: one common 24-bit register/input selection for both ALUs.
  // AF and PC have distinct general/address encodings; AB_SHR is
  // applied ONLY to the general-ALU low word, never the address bus.
  wire [23:0] b_common =
      ({24{alub_reg[`AB_BC]}}  & bc_reg_out) |
      ({24{alub_reg[`AB_DE]}}  & de_reg_out) |
      ({24{alub_reg[`AB_HL]}}  & hl_reg_out) |
      ({24{alub_reg[`AB_IX]}}  & ix_reg) |
      ({24{alub_reg[`AB_IY]}}  & iy_reg) |
      ({24{alub_reg[`AB_SP]}}  & sp_reg) |
      ({24{alub_reg[`AB_DIN]}} & {8'h00, din1_reg, din0_reg}) |
      ({24{alub_reg[`AB_IO]}}  & {8'h00, af_reg_out[15:8], din0_reg}) |
      ({24{alub_reg[`AB_TMP]}} & {8'h00, tmp_reg});

  wire [23:0] alub_mux = b_common |
      ({24{alub_reg[`AB_AF]}} & {8'h00, af_reg_out}) |
      ({24{alub_reg[`AB_PC]}} & {8'h00, pc_reg[15:0]});

  assign alub_in = {alub_mux[23:16],
                    alub_reg[`AB_SHR] ? {alub_mux[15:8], alub_mux[15:8]} : alub_mux[15:0]};

  assign addb_in = b_common |
      ({24{alub_reg[`AB_ADR]}} & pc_reg);

  endmodule
