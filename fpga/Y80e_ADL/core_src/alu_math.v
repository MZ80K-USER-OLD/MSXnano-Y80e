/*******************************************************************************************/
/**                                                                                       **/
/** COPYRIGHT (C) 2011, SYSTEMYDE INTERNATIONAL CORPORATION, ALL RIGHTS RESERVED          **/
/**                                                                                       **/
/** alu math module                                                   Rev 0.0  07/29/2011 **/
/**                                                                                       **/
/*******************************************************************************************/
module alu_math (carry16, carry24, adder_c, adder_hc, adder_out, adder_ov, alua_in, alub_in, aluop_reg,
                 carry_bit, carry_daa, daa_op, word_op);

  input         carry_bit, carry_daa, daa_op, word_op;
  input  [23:0] alua_in, alub_in;
  input  [`AOP_IDX:0] aluop_reg;
  output        carry16, carry24, adder_c, adder_hc, adder_ov;
  output [23:0] adder_out;

  // N2: one inferred native carry chain, as in N0 ALU-B.
  // B is complemented for subtraction; invert carry-in and carry-out
  // to preserve Z80's borrow convention (including SBC).
  wire sub = (aluop_reg == `AOP_SUB) || (aluop_reg == `AOP_BSUB) ||
             (aluop_reg == `AOP_SBC) || (aluop_reg == `AOP_BSBC);
  wire use_c = (aluop_reg == `AOP_ADC) || (aluop_reg == `AOP_BADC) ||
               (aluop_reg == `AOP_SBC) || (aluop_reg == `AOP_BSBC);
  wire cin = (use_c && carry_bit) ^ sub;
  wire [23:0] b_ext = (aluop_reg == `AOP_ADS) ?
                    {{16{alub_in[7]}}, alub_in[7:0]} : alub_in;
  wire [23:0] bx = b_ext ^ {24{sub}};
  // The low dummy bit injects cin using ONE '+' rather than cascading
  // separate 24-bit additions. sum[25] is the final carry.
  wire [25:0] sum_ext = {1'b0, alua_in, 1'b1} + {1'b0, bx, cin};
  assign adder_out = sum_ext[24:1];

  // Carry into bit k = result[k] XOR A[k] XOR B_effective[k].
  // These are logic taps on sum bits, not external chain-break ports.
  // Preserve low word/byte and nibble flag semantics of N1.
  wire c4  = adder_out[4]  ^ alua_in[4]  ^ bx[4]  ^ sub;
  wire c8  = adder_out[8]  ^ alua_in[8]  ^ bx[8]  ^ sub;
  wire c12 = adder_out[12] ^ alua_in[12] ^ bx[12] ^ sub;
  assign carry16 = adder_out[16] ^ alua_in[16] ^ bx[16] ^ sub;
  assign carry24 = sum_ext[25] ^ sub;
  assign adder_c = word_op ? carry16 : daa_op ? carry_daa : c8;
  assign adder_hc = word_op ? c12 : c4;

  // Same opcode-dependent overflow behaviour and original operand signs
  // as the old ALUMATH. Native 24-bit S/Z/PV/C are selected in datapath.
  reg adder_ov;
  always @* begin
    case (aluop_reg)
      `AOP_ADC, `AOP_ADD:
          adder_ov = !(alua_in[15] ^ alub_in[15]) && (alua_in[15] ^ adder_out[15]);
      `AOP_BADC, `AOP_BADD, `AOP_BDEC:
          adder_ov = !(alua_in[7] ^ alub_in[7]) && (alua_in[7] ^ adder_out[7]);
      `AOP_SBC, `AOP_SUB:
          adder_ov = (alua_in[15] ^ alub_in[15]) && (alua_in[15] ^ adder_out[15]);
      `AOP_BSBC, `AOP_BSUB:
          adder_ov = (alua_in[7] ^ alub_in[7]) && (alua_in[7] ^ adder_out[7]);
      default: adder_ov = 1'b0;
    endcase
  end

  endmodule







