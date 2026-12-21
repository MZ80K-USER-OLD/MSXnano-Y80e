module alu24(input [23:0] a,b, input sub,cin,
 output [23:0] y, output [4:0] c, output [2:0] z,v);
 // cin is carry for addition, borrow for subtraction. c is raw carry.
 wire [23:0] bb = b ^ {24{sub}};
 wire c0 = cin ^ sub;
 wire [24:0] chain;
 assign chain[0] = c0;
 genvar i;
 generate for(i=0;i<24;i=i+1) begin: bit_alu
   ALU #(.ALU_MODE(0)) u (.I0(a[i]),.I1(bb[i]),.I3(1'b1),
       .CIN(chain[i]),.COUT(chain[i+1]),.SUM(y[i]));
 end endgenerate
 assign c = {chain[24],chain[16],chain[12],chain[8],chain[4]};
 assign z = {~|y,~|y[15:0],~|y[7:0]};
 assign v = {~(a[23]^bb[23]) & (a[23]^y[23]),
             ~(a[15]^bb[15]) & (a[15]^y[15]),
             ~(a[7]^bb[7]) & (a[7]^y[7])};
endmodule
