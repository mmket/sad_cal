class generator;
int mcnt;
mailbox gen2drv;
event gen_end;

function new(input int mcnt,mailbox gen2drv,event gen_end);
this.mcnt=mcnt;
this.gen2drv=gen2drv;
this.gen_end=gen_end;
endfunction:new

virtual task run();
dtype trans;
int cnt=0;
vld_ctrl_c ctl;
byte refi,din;

ctl=new();

for (int i=16 ; i>=1; i--) begin
    ctl.val_sum=i;
    assert(ctl.randomize());
    ctl.display();
    foreach(ctl.val[j])begin
        trans=new();

        if(ctl.val[j])begin
            if(cnt<=3)begin
                $display("generate fixed data.");
                if(cnt == 'd0) begin
                        refi = 8'h00; din = 8'h00;
                    end else if(cnt == 'd1) begin
                        refi = 8'h00; din = 8'hff;
                    end else if(cnt == 'd2) begin
                        refi = 8'hff; din = 8'h00;
                    end else begin
                        refi = 8'hff; din = 8'hff;
                    end
                    foreach(trans.din_array[m,n])begin
                        trans.din_array[m][n]=din;
                        trans.ref_array[m][n]=refi;
                        end
            end else begin
                assert(trans.randomize());
                end
                cnt++;
                end
                trans.val=ctl.val[j];

                gen2drv.put(trans);
                end
    
end
->gen_end;
endtask:run
endclass:generator
