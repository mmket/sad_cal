module z_scan_model(
    clk,
    rstn,
    sob, 
    zid,
    zid_vld,
);
input wire clk;
input wire rstn;
input wire sob;
output reg [5:0] zid;
output reg zid_vld;
reg [5:0] ras_cnt;

always@(posedge clk or negedge rstn )
if(~rstn)begin
   zid_vld <= 'b0;
   ras_cnt <= 'b0;
end  else if(sob)begin
    zid_vld <= 1'b1;
    ras_cnt <= 'b0;
end else if(zid_vld)begin
   if(ras_cnt == 'd63)
   zid_vld <= 1'b0;
   ras_cnt<= ras_cnt+'d1;
end

always @(*) begin
case(ras_cnt)
    'd0:    zid = 'd0;
    'd1:    zid = 'd1;
    'd2:    zid = 'd8;
    'd3:    zid = 'd9;
    'd4:    zid = 'd2;
    'd5:    zid = 'd3;
    'd6:    zid = 'd10;
    'd7:    zid = 'd11;
    'd8:    zid = 'd16;
    'd9:    zid = 'd17;
    'd10:   zid = 'd24;
    'd11:   zid = 'd25;
    'd12:   zid = 'd18;
    'd13:   zid = 'd19;
    'd14:   zid = 'd26;
    'd15:   zid = 'd27;
    'd16:   zid = 'd4;
    'd17:   zid = 'd5;
    'd18:   zid = 'd12;
    'd19:   zid = 'd13;
    'd20:   zid = 'd6;
    'd21:   zid = 'd7;
    'd22:   zid = 'd14;
    'd23:   zid = 'd15;
    'd24:   zid = 'd20;
    'd25:   zid = 'd21;
    'd26:   zid = 'd28;
    'd27:   zid = 'd29;
    'd28:   zid = 'd22;
    'd29:   zid = 'd23;
    'd30:   zid = 'd30;
    'd31:   zid = 'd31;
    'd32:   zid = 'd32;
    'd33:   zid = 'd33;
    'd34:   zid = 'd40;
    'd35:   zid = 'd41;
    'd36:   zid = 'd34;
    'd37:   zid = 'd35;
    'd38:   zid = 'd42;
    'd39:   zid = 'd43;
    'd40:   zid = 'd48;
    'd41:   zid = 'd49;
    'd42:   zid = 'd56;
    'd43:   zid = 'd57;
    'd44:   zid = 'd50;
    'd45:   zid = 'd51;
    'd46:   zid = 'd58;
    'd47:   zid = 'd59;
    'd48:   zid = 'd36;
    'd49:   zid = 'd37;
    'd50:   zid = 'd44;
    'd51:   zid = 'd45;
    'd52:   zid = 'd38;
    'd53:   zid = 'd39;
    'd54:   zid = 'd46;
    'd55:   zid = 'd47;
    'd56:   zid = 'd52;
    'd57:   zid = 'd53;
    'd58:   zid = 'd60;
    'd59:   zid = 'd61;
    'd60:   zid = 'd54;
    'd61:   zid = 'd55;
    'd62:   zid = 'd62;
    'd63:   zid = 'd63;
endcase
end


endmodule