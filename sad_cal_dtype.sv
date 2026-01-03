class vld_ctrl_c;
    rand bit    val [0:15];
    int         val_sum;

    constraint vld_wave {
        (val.sum with (int'(item))) == val_sum;
    }

    function void display();
        $write("val: ");
        foreach(val[i])
            $write("%0d ", val[i]);

        $display("");
    endfunction
endclass : vld_ctrl_c


class dtype;

static int all_id;
int my_id;
bit [15:0][15:0][7:0] din_array;
bit [15:0][15:0][7:0] ref_array;
bit val;

function new();
my_id=all_id;
all_id++;
endfunction:new

virtual function void rand_gen();
foreach(din_array[i,j])begin
    din_array[i][j]=$urandom();
    ref_array[i][j]=$urandom();
end
endfunction:rand_gen

virtual function void copy(dtype t);
t.din_array=din_array;
t.ref_array=ref_array;
endfunction:copy

virtual function void display();
$display("print data in %0dth dtype instance:",my_id);
$display("din_array:0%h",din_array);
$display("ref_array:0%h",ref_array);
endfunction:display
endclass:dtype

class sad_res_c;
    bit [15:0]  sad;

    function new();
    endfunction : new

    virtual function void display();
        $display("-- print sad result");
        $display("sad: %0h", sad);
    endfunction

    virtual function bit compare(sad_res_c rhs);
        if(this.sad == rhs.sad)
            return(1);
        else
            return(0);
    endfunction
endclass : sad_res_c
