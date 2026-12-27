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

  /*****************************************************************************************/
  /*                                                                                       */
  /* signal declarations                                                                   */
  /*                                                                                       */
  /*****************************************************************************************/
  reg  [23:0] alua_in;
  reg  [23:0] alua_in_0,  alua_in_1,  alua_in_2,  alua_in_3,  alua_in_4,  alua_in_5;
  reg  [23:0] alua_in_6,  alua_in_7,  alua_in_8,  alua_in_9,  alua_in_10, alua_in_11;
  reg  [23:0] alua_in_12, alua_in_13, alua_in_14;

  wire [23:0] adda_in;
  wire [23:0] adda_in_0,  adda_in_1,  adda_in_2,  adda_in_4,  adda_in_5,  adda_in_12;
  wire [23:0] adda_in_14;

  /*****************************************************************************************/
  /*                                                                                       */
  /* alu input a select                                                                    */
  /*                                                                                       */
  /*****************************************************************************************/
  always @ (alua_reg or aa_reg_out or bit_mask or daa_out or ii_reg or int_addr or
            hl_reg_out or ix_reg or iy_reg or pc_reg or rr_reg or rst_addr) begin
    alua_in_0  = 24'h0;
    alua_in_1  = 24'h0;
    alua_in_2  = 24'h0;
    alua_in_3  = 24'h0;
    alua_in_4  = 24'h0;
    alua_in_5  = 24'h0;
    alua_in_6  = 24'h0;
    alua_in_7  = 24'h0;
    alua_in_8  = 24'h0;
    alua_in_9  = 24'h0;
    alua_in_10 = 24'h0;
    alua_in_11 = 24'h0;
    alua_in_12 = 24'h0;
    alua_in_13 = 24'h0;
    alua_in_14 = 24'h0;
    if (alua_reg[`AA_ONE]) alua_in_0  = 24'h000001;
    if (alua_reg[`AA_M1])  alua_in_1  = 24'hffffff;
    if (alua_reg[`AA_M2])  alua_in_2  = 24'h00fffe;
    if (alua_reg[`AA_HL])  alua_in_3  = hl_reg_out;
    if (alua_reg[`AA_IX])  alua_in_4  = ix_reg;
    if (alua_reg[`AA_IY])  alua_in_5  = iy_reg;
    if (alua_reg[`AA_PC])  alua_in_6  = {8'h00, pc_reg};
    if (alua_reg[`AA_AA])  alua_in_7  = {16'h0000, aa_reg_out};
    if (alua_reg[`AA_BIT]) alua_in_8  = {16'h0000, bit_mask};
    if (alua_reg[`AA_DAA]) alua_in_9  = {16'h0000, daa_out};
    if (alua_reg[`AA_II])  alua_in_10 = {16'h0000, ii_reg};
    if (alua_reg[`AA_RR])  alua_in_11 = {16'h0000, rr_reg};
    if (alua_reg[`AA_INT]) alua_in_12 = {8'h00, int_addr};
    if (alua_reg[`AA_TMP]) alua_in_13 = {8'h00, tmp_reg};
    if (alua_reg[`AA_RST]) alua_in_14 = {16'h0000, rst_addr};
    end

  always @ (alua_in_0  or alua_in_1  or alua_in_2  or alua_in_3  or alua_in_4  or
            alua_in_5  or alua_in_6  or alua_in_7  or alua_in_8  or alua_in_9  or
            alua_in_10 or alua_in_11 or alua_in_12 or alua_in_13 or alua_in_14) begin
    alua_in = alua_in_0  | alua_in_1  | alua_in_2  | alua_in_3  | alua_in_4  |
              alua_in_5  | alua_in_6  | alua_in_7  | alua_in_8  | alua_in_9  |
              alua_in_10 | alua_in_11 | alua_in_12 | alua_in_13 | alua_in_14;
    end

  /*****************************************************************************************/
  /*                                                                                       */
  /* address alu input a select                                                            */
  /*                                                                                       */
  /*****************************************************************************************/
  // N7: sign-extend step constants, retain the index register's bank.
  assign adda_in_0  = (alua_reg[`AA_ONE]) ? 24'h000001 : 24'h000000;
  assign adda_in_1  = (alua_reg[`AA_M1])  ? 24'hffffff : 24'h000000;
  assign adda_in_2  = (alua_reg[`AA_M2])  ? 24'hfffffe : 24'h000000;
  assign adda_in_4  = (alua_reg[`AA_IX])  ? ix_reg : 24'h000000;
  assign adda_in_5  = (alua_reg[`AA_IY])  ? iy_reg : 24'h000000;
  assign adda_in_12 = (alua_reg[`AA_INT]) ? {8'h00, int_addr} : 24'h000000;
  assign adda_in_14 = (alua_reg[`AA_RST]) ? {16'h0000, rst_addr} : 24'h000000;

  assign adda_in = adda_in_0  | adda_in_1  | adda_in_2  | adda_in_4  | adda_in_5 |
                   adda_in_12 | adda_in_14;

  endmodule








