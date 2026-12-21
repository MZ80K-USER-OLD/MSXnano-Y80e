`timescale 1ns/1ps
module tb_alu_math_n2;
 reg [23:0] a,b;
 reg [5:0] op;
 reg ci,dc,daa,word_op;
 wire [23:0] r;
 wire [15:0] ref_r;
 wire c16,c24,c,h,v,ref_c16,ref_c,ref_h,ref_v;
 alu_math dut(.carry16(c16),.carry24(c24),.adder_c(c),.adder_hc(h),.adder_out(r),.adder_ov(v),
   .alua_in(a),.alub_in(b),.aluop_reg(op),.carry_bit(ci),.carry_daa(dc),.daa_op(daa),.word_op(word_op));
 alu_math_n1_ref old(.carry16(ref_c16),.adder_c(ref_c),.adder_hc(ref_h),.adder_out(ref_r),.adder_ov(ref_v),
   .alua_in(a[15:0]),.alub_in(b[15:0]),.aluop_reg(op),.carry_bit(ci),.carry_daa(dc),.daa_op(daa),.word_op(word_op));
 reg [23:0] effective_b;
 reg signed [25:0] expected;
 reg expected_c;
 reg sub,use_c;
 integer n,i,j,k,m;
 integer seed=32'h0502;
 reg [23:0] boundary [0:15];
 task check;
 begin
   #1;
   if ({r[15:0],c16,c,h,v} !== {ref_r,ref_c16,ref_c,ref_h,ref_v})
     $fatal(1,"N1 low-word/flag mismatch: op=%h a=%h b=%h cin=%b",op,a,b,ci);
   sub=(op==`AOP_SUB || op==`AOP_BSUB || op==`AOP_SBC || op==`AOP_BSBC);
   use_c=(op==`AOP_ADC || op==`AOP_BADC || op==`AOP_SBC || op==`AOP_BSBC);
   effective_b=op==`AOP_ADS ? {{16{b[7]}},b[7:0]} : b;
   if(sub) expected=$signed({2'b00,a})-$signed({2'b00,effective_b})-(use_c&&ci);
   else expected=$signed({2'b00,a})+$signed({2'b00,effective_b})+(use_c&&ci);
   expected_c=sub ? (expected<0) : (expected>26'sh0ffffff);
   if({c24,r} !== {expected_c,expected[23:0]})
     $fatal(1,"N2 native result mismatch: op=%h a=%h b=%h cin=%b",op,a,b,ci);
   n=n+1;
 end
 endtask
 initial begin
   n=0;
   boundary[0]=0; boundary[1]=1; boundary[2]=15; boundary[3]=16;
   boundary[4]=127; boundary[5]=128; boundary[6]=255; boundary[7]=256;
   boundary[8]=4095; boundary[9]=4096; boundary[10]=32767; boundary[11]=32768;
   boundary[12]=65535; boundary[13]=65536; boundary[14]=24'h7fffff; boundary[15]=24'hffffff;
   for(i=0;i<16;i=i+1) for(j=0;j<16;j=j+1) for(k=0;k<64;k=k+1)
    for(m=0;m<16;m=m+1) begin
      a=boundary[i]; b=boundary[j]; op=k; {ci,dc,daa,word_op}=m; check;
    end
   for(i=0;i<100000;i=i+1) begin
      a=$random(seed); b=$random(seed); op=$random(seed); {ci,dc,daa,word_op}=$random(seed); check;
   end
   $display("PASS %0d RTL differential ALUMATH vectors",n); $finish;
 end
endmodule
