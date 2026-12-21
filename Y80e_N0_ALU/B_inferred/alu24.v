module alu24(input [23:0] a,b, input sub,cin,
 output [23:0] y, output [4:0] c, output [2:0] z,v);
 // cin is carry for addition, borrow for subtraction. c is raw carry.
 wire [23:0] bb = b ^ {24{sub}};
 wire c0 = cin ^ sub;
 wire [24:0] sum = {1'b0,a} + {1'b0,bb} + c0;
 assign y = sum[23:0];
 // Carry into bit k = sum[k] XOR a[k] XOR bb[k].
 assign c = {sum[24],y[16]^a[16]^bb[16],y[12]^a[12]^bb[12],y[8]^a[8]^bb[8],y[4]^a[4]^bb[4]};
 assign z = {~|y,~|y[15:0],~|y[7:0]};
 assign v = {~(a[23]^bb[23]) & (a[23]^y[23]),
             ~(a[15]^bb[15]) & (a[15]^y[15]),
             ~(a[7]^bb[7]) & (a[7]^y[7])};
endmodule
