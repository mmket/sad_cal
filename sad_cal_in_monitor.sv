class in_monitor;
mailbox in_mon2scb;
vxio_mon io;
dtype       trans;

function new (mailbox in_mon2scb,vxio_mon io);
this.in_mon2scb=in_mon2scb;
this.io=io;
endfunction

virtual task run();
    forever begin
        @(io.cb_mon);
        if((io.cb_mon.cal_en=='b1)&&(io.rstn=='b1))begin
        trans=new();
        trans.din_array=io.cb_mon.din;
        trans.ref_array=io.cb_mon.refi;
        in_mon2scb.put(trans);
        end
    end
    endtask:run
    
endclass:in_monitor
    