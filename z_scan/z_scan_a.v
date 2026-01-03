module z_scan(
    sob         ,
    zid         ,
    zid_vld     ,

    clk         ,
    rstn         
);

input   wire            sob         ;   //1T pulse
input   wire            clk, rstn   ;

output  wire    [5:0]   zid         ;
output  reg             zid_vld     ;   //valid 1T after sob


reg     [5:0]   ras_cnt     ;   //raster-scan cnt
wire    [2:0]   xloc, yloc  ;

assign  xloc    = ras_cnt[2:0];
assign  yloc    = ras_cnt[5:3];

assign  zid     = {yloc[2], yloc[0], xloc[1], yloc[1], xloc[2], xloc[0]};


always @(posedge clk or negedge rstn)
if(~rstn) begin
    zid_vld     <= 1'b0;
    ras_cnt     <= 'd0;
end else if(sob) begin
    zid_vld     <= 1'b1;
    ras_cnt     <= 'd0;
end else if(zid_vld) begin
    if(ras_cnt == 'd63)
        zid_vld <= 1'b0;

    ras_cnt     <= ras_cnt + 'd1;
end

endmodule