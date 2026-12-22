`timescale 1ns/1ps
module tb_native_n3;
 reg [23:0] a,b,math;
 reg [5:0] op;
 reg [1:0] unit_sel;
 reg [7:0] shift,le,ex,mem;
 reg [15:0] mul;
 reg hi,word_op,ci,mc,mh,sc;
 reg [2:0] src;
 wire [23:0] logic24, bus24;
 wire [15:0] old_logic,old_bus;
 wire lc,lh,olc,olh;
 wire c,h,one,p,s,z,oc,oh,oo,opar,os,oz;
 alu_log log3(.logic_c(lc),.logic_hc(lh),.logic_out(logic24),.alua_in(a),.alub_in(b),.aluop_reg(op),.carry_bit(ci));
 alu_log_n2_ref log2(.logic_c(olc),.logic_hc(olh),.logic_out(old_logic),.alua_in(a[15:0]),.alub_in(b[15:0]),.aluop_reg(op),.carry_bit(ci));
 aluout out3(.cry_nxt(c),.data_bus(bus24),.hcar_nxt(h),.one_nxt(one),.par_nxt(p),.sign_nxt(s),.zero_nxt(z),
  .adder_c(mc),.adder_hc(mh),.adder_out(math),.hi_byte(hi),.logic_c(lc),.logic_hc(lh),.logic_out(logic24),
  .shft_c(sc),.shft_out(shift),.mult_out(mul),.unit_sel(unit_sel),.word_op(word_op),
  .upper_src_lea(src[0]),.upper_src_ex(src[1]),.upper_src_mem(src[2]),.lea_upper(le),.ex_upper(ex),.mem_upper(mem));
 aluout_n2_ref out2(.cry_nxt(oc),.data_bus(old_bus),.hcar_nxt(oh),.one_nxt(oo),.par_nxt(opar),.sign_nxt(os),.zero_nxt(oz),
  .adder_c(mc),.adder_hc(mh),.adder_out(math[15:0]),.hi_byte(hi),.logic_c(olc),.logic_hc(olh),.logic_out(old_logic),
  .shft_c(sc),.shft_out(shift),.mult_out(mul),.unit_sel(unit_sel),.word_op(word_op));
 integer seed=32'h0503,n,i,j,k;
 reg [7:0] expected_hi;
 task check;
 begin
  #1;
  if({logic24[15:0],lc,lh,bus24[15:0],c,h,one,p,s,z} !==
     {old_logic,olc,olh,old_bus,oc,oh,oo,opar,os,oz})
    $fatal(1,"N3 low-word/flag mismatch: op=%h unit=%h",op,unit_sel);
  expected_hi = src!=0 ? ((src[0]?le:0)|(src[1]?ex:0)|(src[2]?mem:0)):
     unit_sel==1?math[23:16]:unit_sel==0&&op==`AOP_PASS?b[23:16]:
     unit_sel==0&&op==`AOP_APAS?a[23:16]:8'h00;
  if(bus24[23:16]!==expected_hi)$fatal(1,"N3 upper lane mismatch");
  n=n+1;
 end
 endtask
 task random_data;
 begin
   a=$random(seed);b=$random(seed);math=$random(seed);shift=$random(seed);
   mul=$random(seed);le=$random(seed);ex=$random(seed);mem=$random(seed);
   {hi,word_op,ci,mc,mh,sc}=$random(seed);
 end
 endtask
 initial begin
  n=0;
  for(i=0;i<64;i=i+1)for(j=0;j<4;j=j+1)for(k=0;k<8;k=k+1)begin
   op=i;unit_sel=j;src=k;random_data;check;
  end
  for(i=0;i<100000;i=i+1)begin
   op=$random(seed);unit_sel=$random(seed);src=$random(seed);random_data;check;
  end
  $display("PASS %0d RTL differential ALULOG/ALUOUT vectors",n);$finish;
 end
endmodule
