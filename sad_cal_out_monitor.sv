class out_monitor;
    mailbox out_mon2chk;
    sad_res_c trans;
    vxio_mon io;

    function new(mailbox out_mon2chk,vxio_mon io);
        this.out_mon2chk=out_mon2chk;
        this.io=io;
    endfunction:new

    virtual task run();
    forever begin
        @(io.cb_mon);
        if((io.rstn==1'b1)&&(io.cb_mon.sad_val==1'b1))begin
            trans=new();
            trans.sad=io.cb_mon.sad;
            out_mon2chk.put(trans);

    end
    end
    endtask:run
    
endclass:out_monitor