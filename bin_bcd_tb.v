model tb()
input reg clk;
 input reg rstn;
 input reg [10:0] bin;
 input reg bin_vld;
 output wire [16:0] bcd;
 output wire bcd_vld;

 output wire ref_bcd;

 initial begin
    boxing



    model 