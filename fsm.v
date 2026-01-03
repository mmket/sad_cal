module seq_detect_fsm(
    en,
    din,
    match,
    clk,
    rstn
);
input wire  en;
input wire  din;
output reg match;
input wire clk,rstn;

reg [1:0] sta,nsta;

parameter [1:0] s_idle='d0,s_1='d1,s_10='d2,s_101='d3;
always@(posedge clk or negedge rstn)
if(!rstn)
   sta <= s_idle;
else 
   sta <= nsta;

always@(*)begin
    nsta =sta;
if(en)begin
    case (sta)
    s_idle:begin
        if(din)
           nsta = s_1;  
           end   
    s_1:begin
        if(!din)
           nsta = s_10;
    end       
    s_10:begin
        if(din)
           nsta=s_101;
        else
           nsta =s_idle;
        end
    s_101:begin
        if(din)
          nsta=s_1;
        else
          nsta=s_10;
    end             
    default:begin
        nsta=s_idle;
        end
    endcase   
end else begin
    nsta =sta;
end
end    
always@(posedge clk or negedge rstn)
if(!rstn)
else if(en &&(sta = s_101)&& din)
    match <= 1'b1
    else if(match)
    match<=1'b0
endmodule    