// R26 normal memory map. Combinational; caller must latch transaction selection.
// Not connected to the production bus in v0.5.0b.
module adl_address_decoder (
 input [23:0] cpu_addr24,
 input [7:0] mbase,
 input mem_cycle,
 output msx_select,
 output [15:0] msx_addr16,
 output ext_select,
 output reg ext_mapped,
 output reg [22:0] physical_addr
);
 wire [7:0] bank = cpu_addr24[23:16];
 assign msx_select = mem_cycle && (bank == mbase);
 assign msx_addr16 = msx_select ? cpu_addr24[15:0] : 16'h0000;
 assign ext_select = mem_cycle && (bank != mbase);
 always @* begin
   ext_mapped = 1'b0;
   physical_addr = 23'h000000;
   if (ext_select) begin
     if (bank <= 8'h1b) begin
       ext_mapped = 1'b1;
       physical_addr = 23'h640000 + cpu_addr24[22:0];
     end else if (bank >= 8'h40 && bank <= 8'h5f) begin
       ext_mapped = 1'b1;
       physical_addr = cpu_addr24[22:0];
     end else if (bank >= 8'h60 && bank <= 8'h63) begin
       ext_mapped = 1'b1;
       physical_addr = {5'b11000,cpu_addr24[15:0],cpu_addr24[17:16]};
     end
   end
 end
endmodule
