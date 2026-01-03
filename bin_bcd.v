module bin_bcd(
  clk,
  rstn,
  bin,
  bin_vld,
  bcd;
  bcd_vld
)
 input reg clk;
 input reg rstn;
 input reg [10:0] bin;
 input reg bin_vld;
 output wire [16:0] bcd;
 output wire bcd_vld;

 reg [2:0] cnt;
 reg [15:0] bcd_d0;
 reg [11:0] bcd_d1;

 always(posedge clk or negedge rstn)
 if(!rstn)
 bin_vld<='b1;
 else
 bin_vld<='b0;
 always(*)
 if(bin_vld)begin
 cnt='d0;
 else if (cnt=='d2) begin
    bcd_vld<='b1;
    end
    else begin
        cnt=cnt+'b1;
    end
    end
    
    if (bin>='d0)
    bcd_d0=bin;
    else if
    bcd_d0=

    if(bin>='d1000)
    bcd_d1=bcd-'d1000;
    else if
    bcd_d1=bcd;

endmodule