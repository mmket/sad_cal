class scoreboard;
    mailbox in_mon2scb;
    mailbox scb2chk;

    function new(mailbox in_mon2scb,mailbox scb2chk);
    this.in_mon2scb=in_mon2scb;
    this.scb2chk=scb2chk;
    endfunction

    task cal_expected ();
        dtype i_trans;
        sad_res_c    o_trans;

        bit [15:0] tmp;
        bit [15:0] sad;

        sad=0;

forever begin
        in_mon2scb.peek(i_trans);
        foreach (i_trans.din_array[j,i])begin
            if(i_trans.din_array[j][i]>i_trans.ref_array[j][i])begin
            tmp=i_trans.din_array[j][i]-i_trans.ref_array[j][i];
            end else begin
            tmp=i_trans.ref_array[j][i]-i_trans.din_array[j][i];
            end
            sad+=tmp;
            end
        in_mon2scb.get(i_trans);
        o_trans=new();
        o_trans.sad=sad;
        scb2chk.put(o_trans);
        end
    endtask:cal_expected

    task run();
    forever begin
        cal_expected();
        end
    endtask:run
endclass