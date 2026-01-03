class Environment;
mailbox     gen2drv;
mailbox     in_mon2scb;
mailbox     scb2chk;
mailbox     mon2chk;
generator   gen;
Driver      drv;
in_monitor  in_mon;
out_monitor out_mon;
scoreboard  scb;
sad_checker chk;
event       gen_end;
vxio_tb io;
vxio_mon    io_mon;

function new(vxio_tb io,vxio_mon io_mon);
this.io=io;
this.io_mon=io_mon;
endfunction

virtual function void build();
gen2drv = new(2);
in_mon2scb  =new(1);
scb2chk     =new(8);
mon2chk     =new(1);
gen     =new(20, gen2drv, gen_end);
drv     =new(gen2drv, io);
in_mon  =new(in_mon2scb, io_mon);
out_mon =new(mon2chk, io_mon);
scb     =new(in_mon2scb, scb2chk);
chk     =new(scb2chk, mon2chk);
endfunction:build

virtual task run();
fork
    gen.run();
    drv.run();
    in_mon.run();
    out_mon.run();
    scb.run();
    chk.run();
join_none

@(gen_end); 
   #100ns;
endtask:run

 virtual function void wrap_up();
        chk.wrap_up();
    endfunction : wrap_up

endclass:Environment