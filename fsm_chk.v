module fsm_chk(
    din,
    clk,
    rstn,
    chk_sta
)
input wire clk;
input wire din;
input wire rstn;
output reg chk_sta;

parameter   [2:0]   s_idle = 'd0, s_dly15 = 'd1, s_out_h = 'd2, s_dly15_chk = 'd3,
                    s_out_h_chk = 'd4, s_out_l_chk = 'd5, s_final_h = 'd6;

reg [2:0] sta;
reg nsta;
reg [3:0] tcnt;
reg [7:0] tcnt_a;
reg [3:0] tcnt_b;
reg [3:0] tcnt_c;
reg [7:0] tcnt_d;
reg [3:0] ccnt;


always@(posedge clk or negedge rstn) 
if(!rstn)
  sta<=idle;
  chk_sta<='d0;
  tcnt    <= 'd0;
  tcnt_a<='d0;
  tcnt_b<='d0;
  tcnt_c<='d0;
  tcnt_d<='d0
  ccnt    <= 'd0;

else if begin
    case(sta)
    idle:begin
        if(din)
        sta<=dly_a；
    end
    dly_a:begin        
if(tcnt=='d14)
   tcnt<='d0;
   sta=out_h;
   chk_sta<='b1;
 else   
  tcnt=tcnt+'b1;
  end

    out_h: begin
        if(tcnt_a=='d99)
        tcnt_a='d0;
        sta=dly_a_chk;
        chk_sta<='d0
        else
    tcnt_a=tcnt_a+'b1;
    end

    dly_a_chk:begin
        if(tcnt_b=='d15)begin
        tcnt_b<='d0;
        else if(din)begin
        sta=out_h_chk;
        chk_sta<=1'b1;
        end else begin
        sta=out_l_chk;
        chk_sta<=1'b0;
        end
        end else begin
        tcnt_b=tcnt_b+'b1;
        end
    end    

    out_l_chk:begin
        if(tcnt_c='d15)begin
            tcnt_c<='d0;
            ccnt<='d0;
        else if (bin)begin
            sta<=out_h_chk;
            chk_sta<='d1;
        end else begin
            sta<=out_l_chk;
            chk_sta<='d0;
            end
        end else begin
            tcnt_c=tcnt_c+'d1;
           end

    out_h_chk:begin
        if(din=1&&ccnt=9&&tcnt_d=100)
        nsta=final_h;
        else if(din=1&&tcnt_d=100)
        nsta=out_h_chk;
        ccnt=ccnt+1;
        else if(din=0&&tcnt_d=100)
        nsta=out_l_chk;
        else
        tcnt_d=tcnt_d+1;
        end


endcase
end
end
    
 
endmodule