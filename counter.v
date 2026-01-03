module counter(
    input wire en,
    input wire clk,
    input wire rstn,
    output reg [3:0] cnt
);
always@(posedge clk or negedge rstn)
if(!rstn)
  cnt<= 1'b0;
else if(en)
  cnt<=cnt+1;

endmodule