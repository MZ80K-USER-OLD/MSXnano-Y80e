/*******************************************************************************************/
/**                                                                                       **/
/** ORIGINAL COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED **/
/** COPYRIGHT (C) 2012, SERGEY BELYASHOV                                                  **/
/**                                                                                       **/
/** alu a input multiplexer module                                    Rev 0.0  06/13/2012 **/
/**                                                                                       **/
/*******************************************************************************************/
module aluamux (adda_in, alua_in, alua_reg, aa_reg_out, bit_mask, daa_out, hl_reg_out,
                ii_reg, int_addr, ix_reg, iy_reg, pc_reg, rr_reg, rst_addr, tmp_reg);

  input   [7:0] aa_reg_out;    /* a register output                                        */
  input   [7:0] bit_mask;      /* bit mask for bit operations                              */
  input   [7:0] daa_out;       /* daa constant                                             */
  input   [7:0] ii_reg;        /* i register output                                        */
  input   [7:0] rr_reg;        /* r register output                                        */
  input   [7:0] rst_addr;      /* restart address                                          */
  input  [23:0] hl_reg_out;    /* hl register output                                       */
  input  [15:0] int_addr;      /* interrupt address                                        */
  input  [23:0] ix_reg;        /* ix register output                                       */
  input  [23:0] iy_reg;        /* iy register output                                       */
  input  [15:0] pc_reg;        /* pc register output                                       */
  input  [15:0] tmp_reg;       /* tmp register output                                      */
  input  [`ALUA_IDX:0] alua_reg;   /* pipelined alu input a mux control                    */
  output [23:0] adda_in;       /* address alu a input bus                                  */
  output [23:0] alua_in;       /* alu a input bus                                          */

  // N9: the general and address ALUs share the same 24-bit gated
  // operand contribution. Keep the legacy general-ALU -2 constant
  // zero-extended; the address ALU needs its sign-extended form.
  // Preserve the original OR semantics for zero/multiple select bits.
  wire [23:0] a_common =
      ({24{alua_reg[`AA_ONE]}} & 24'h000001) |
      ({24{alua_reg[`AA_M1]}}  & 24'hffffff) |
      ({24{alua_reg[`AA_M2]}}  & 24'h00fffe) |
      ({24{alua_reg[`AA_IX]}}  & ix_reg) |
      ({24{alua_reg[`AA_IY]}}  & iy_reg) |
      ({24{alua_reg[`AA_INT]}} & {8'h00, int_addr}) |
      ({24{alua_reg[`AA_RST]}} & {16'h0000, rst_addr});

  assign alua_in = a_common |
      ({24{alua_reg[`AA_HL]}}  & hl_reg_out) |
      ({24{alua_reg[`AA_PC]}}  & {8'h00, pc_reg}) |
      ({24{alua_reg[`AA_AA]}}  & {16'h0000, aa_reg_out}) |
      ({24{alua_reg[`AA_BIT]}} & {16'h0000, bit_mask}) |
      ({24{alua_reg[`AA_DAA]}} & {16'h0000, daa_out}) |
      ({24{alua_reg[`AA_II]}}  & {16'h0000, ii_reg}) |
      ({24{alua_reg[`AA_RR]}}  & {16'h0000, rr_reg}) |
      ({24{alua_reg[`AA_TMP]}} & {8'h00, tmp_reg});

  assign adda_in = a_common |
      ({24{alua_reg[`AA_M2]}} & 24'hff0000);

  endmodule
