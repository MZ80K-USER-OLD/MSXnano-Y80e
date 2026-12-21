module top(input clk, input serial_in, input load, output serial_out);
 // Serial I/O keeps the package pin count low. All variants identical.
 reg [49:0] shift_in;
 reg [23:0] a_reg,b_reg;
 reg sub_reg,cin_reg;
 wire [23:0] y;
 wire [4:0] c;
 wire [2:0] z,v;
 reg [34:0] result_reg, shift_out;
 alu24 dut(a_reg,b_reg,sub_reg,cin_reg,y,c,z,v);
 always @(posedge clk) begin
   shift_in <= {shift_in[48:0],serial_in};
   a_reg <= shift_in[23:0];
   b_reg <= shift_in[47:24];
   sub_reg <= shift_in[48];
   cin_reg <= shift_in[49];
   result_reg <= {v,z,c,y};
   if(load) shift_out <= result_reg;
   else shift_out <= {shift_out[33:0],1'b0};
 end
 assign serial_out = shift_out[34];
endmodule
