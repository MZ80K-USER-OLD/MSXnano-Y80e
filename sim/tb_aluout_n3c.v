`timescale 1ns/1ps
// Compare the actual N3c ALUOUT against the unmodified N3b ALUOUT
// plus the original external upper-byte source selection.
module tb_aluout_n3c;
  reg [23:0] math;
  reg [15:0] logic_result, mult;
  reg [7:0] shft, lea, ex, mem;
  reg [3:0] sel;
  reg [1:0] unit_sel;
  reg hi, word_op;
  reg ac, ah, lc, lh, sc;
  wire [23:0] actual;
  wire [15:0] ref_low;
  wire [7:0] ref_upper =
       ({8{sel[0]}} & math[23:16]) |
       ({8{sel[1]}} & lea) | ({8{sel[2]}} & ex) |
       ({8{sel[3]}} & mem);
  wire [5:0] flags, ref_flags;
  aluout dut(
     .data_bus(actual), .adder_out(math), .logic_out(logic_result),
     .shft_out(shft), .mult_out(mult), .hi_byte(hi), .word_op(word_op),
     .unit_sel(unit_sel), .adder_c(ac), .adder_hc(ah), .logic_c(lc),
     .logic_hc(lh), .shft_c(sc), .cry_nxt(flags[5]), .hcar_nxt(flags[4]),
     .one_nxt(flags[3]), .par_nxt(flags[2]), .sign_nxt(flags[1]), .zero_nxt(flags[0]),
     .upper_src_arith(sel[0]), .upper_src_lea(sel[1]),
     .upper_src_ex(sel[2]), .upper_src_mem(sel[3]),
     .lea_upper(lea), .ex_upper(ex), .mem_upper(mem));
  aluout_n3b_ref ref_dut(
     .data_bus(ref_low), .adder_out(math[15:0]), .logic_out(logic_result),
     .shft_out(shft), .mult_out(mult), .hi_byte(hi), .word_op(word_op),
     .unit_sel(unit_sel), .adder_c(ac), .adder_hc(ah), .logic_c(lc),
     .logic_hc(lh), .shft_c(sc), .cry_nxt(ref_flags[5]), .hcar_nxt(ref_flags[4]),
     .one_nxt(ref_flags[3]), .par_nxt(ref_flags[2]), .sign_nxt(ref_flags[1]),
     .zero_nxt(ref_flags[0]));
  integer s,u,h,w,f,k;
  integer count=0;
  integer seed=32'h050003c;
  task compare;
    begin
      #1;
      if (actual !== {ref_upper,ref_low} || flags !== ref_flags)
        $fatal(1,"ALUOUT mismatch sel=%h unit=%h hi=%b word=%b actual=%h expected=%h flags=%b/%b",
               sel,unit_sel,hi,word_op,actual,{ref_upper,ref_low},flags,ref_flags);
      count=count+1;
    end
  endtask
  initial begin
    for(s=0;s<16;s=s+1)
     for(u=0;u<4;u=u+1)
      for(h=0;h<2;h=h+1)
       for(w=0;w<2;w=w+1)
        for(f=0;f<32;f=f+1)
         for(k=0;k<16;k=k+1) begin
           sel=s; unit_sel=u; hi=h; word_op=w; {ac,ah,lc,lh,sc}=f;
           case(k)
             0: begin math=24'h000000; logic_result=0; mult=0; shft=0; lea=0; ex=0; mem=0; end
             1: begin math=24'hffffff; logic_result=16'hffff; mult=16'hffff; shft=8'hff; lea=8'hff; ex=8'hff; mem=8'hff; end
             2: begin math=24'h80ffff; logic_result=16'h8000; mult=16'h0080; shft=8'h80; lea=8'h55; ex=8'haa; mem=8'h81; end
             3: begin math=24'h010000; logic_result=16'h0001; mult=16'h0100; shft=8'h01; lea=8'h01; ex=8'h80; mem=8'hfe; end
             default: begin
               math=$random(seed); logic_result=$random(seed);
               mult=$random(seed); shft=$random(seed); lea=$random(seed); ex=$random(seed); mem=$random(seed);
             end
           endcase
           compare;
         end
    $display("PASS N3c vs N3b actual RTL: %0d ALUOUT data/flag combinations",count);
    $finish;
  end
endmodule
