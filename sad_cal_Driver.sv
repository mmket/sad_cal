class Driver;
mailbox gen2drv;
vxio_tb io;

    function new(mailbox gen2drv,vxio_tb io);
    this.gen2drv=gen2drv;
    this.io=io;
    endfunction :new

virtual task run();
    dtype   trans;

    io.cb_tb.cal_en<='b0;
    @(io.cb_tb);
    @(posedge io.rstn);
    @(io.cb_tb);

    forever begin
        gen2drv.get(trans);
        $display("Info:at %0t,generator display trans data",$time);
        if(trans.val)begin
        io.cb_tb.cal_en<=1'b1;
        io.cb_tb.din_array<=trans.din_array;
        io.cb_tb.ref_array<=trans.ref_array;
        @(io.cb_tb);
        io.cb_tb.cal_en<=1'b0;
        end else begin
        @(io.cb_tb);
          end  
    end
    endtask:run

endclass:Driver