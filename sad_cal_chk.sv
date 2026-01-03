class sad_checker;
    mailbox scb2chk;
    mailbox out_mon2chk;

    int ok_cnt;
    int fail_cnt;

    function new(mailbox scb2chk,mailbox out_mon2chk);
        this.scb2chk=scb2chk;
        this.out_mon2chk=out_mon2chk;
    endfunction:new

    virtual task check_res();

    sad_res_c dut_res;
    sad_res_c ref_res;

    forever begin
        out_mon2chk.peek(dut_res);
        if(scb2chk.try_get(ref_res))begin
            if(ref_res.compare(dut_res))begin
                ok_cnt++;
            end else begin
                fail_cnt++;   
                $display("DUT error:data compare fail,ref is %0h,dut is %0h",ref_res.sad,dut_res.sad);
                end
            end else begin
            $display("Sim Env error: mailbox is empty when need data check.");
        end
        out_mon2chk.get(dut_res);
        end
    endtask:check_res

    virtual task run();
    forever begin
        check_res();
    end
    endtask:run

    virtual function void wrap_up();
    $display("SIM result");
    $display("Sim with 0%d error and 0%d success.",fail_cnt,ok_cnt);
    $display();
    endfunction:wrap_up

    
endclass:sad_checker