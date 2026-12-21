`timescale 1ns/1ps
module tb;
 reg [23:0] a,b; reg sub,cin;
 wire [23:0] y; wire [4:0] c; wire [2:0] z,v;
 alu24 dut(a,b,sub,cin,y,c,z,v);
 integer i,k,w; reg [24:0] refsum, mask, aa,bb; reg [23:0] expected;
 reg [4:0] ec; reg [2:0] ez,ev;
 task check;
 begin
  #1;
  refsum={1'b0,a}+{1'b0,(b^{24{sub}})}+(cin^sub);
  expected=refsum[23:0];
  for(k=0;k<5;k=k+1) begin
   case(k) 0:w=4;1:w=8;2:w=12;3:w=16;4:w=24;endcase
   mask=(25'd1<<w)-1;
   aa={1'b0,a}&mask; bb={1'b0,(b^{24{sub}})}&mask;
   refsum=aa+bb+(cin^sub); ec[k]=refsum[w];
  end
  for(k=0;k<3;k=k+1) begin
   w=(k+1)*8; mask=(25'd1<<w)-1;
   ez[k]=(({1'b0,expected}&mask)==0);
   ev[k]=(a[w-1]==(b[w-1]^sub))&&(a[w-1]!=expected[w-1]);
  end
  if({y,c,z,v} !== {expected,ec,ez,ev}) begin
   $display("FAIL a=%h b=%h sub=%b cin=%b",a,b,sub,cin); $fatal(1);
  end
 end endtask
 initial begin
  for(i=0;i<100000;i=i+1) begin
   a=$random; b=$random; sub=$random; cin=$random; check;
  end
  for(i=0;i<24;i=i+1) begin
   a=(24'd1<<i)-1; b=1; sub=0; cin=0; check;
   a=24'd1<<i; b=1; sub=1; cin=0; check;
  end
  $display("PASS 100048 vectors"); $finish;
 end
endmodule
