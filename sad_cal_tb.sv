`timescale 1ns/10ps

module tb;

logic rstn,clk;

logic [15:0][15:0] din_array;
logic [15:0][15:0] ref_array;
logic cal_en;
logic [15:0] sad;
logic sad_val;

always#(10/2.0)begin
    clk=~clk;
    end

    initial begin
        rstn=0;
        clk=0;
        repeat(3)@(posedge clk);
        #1;
        rstn=1;
    end

    ios io(.clk(clk),.rstn(rstn));

    sad_cal  u_sad_cal(
    .din        (io.din      ),
    .refi       (io.refi      ),
    .cal_en     (io.cal_en     ),

    .sad        (io.sad        ),
    .sad_val    (io.sad_val    ),

    .clk        (io.clk        ),
    .rstn       (io.rstn       ) 
);

test u_test(.io(io),.io_mon(io));

endmodule :tb