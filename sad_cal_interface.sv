interface ios(input logic clk, input logic rstn);
    logic[15:0][15:0][7:0] din_array;
    logic[15:0][15:0][7:0] ref_array ;
    logic[2047:0]din;
    logic[2047:0]refi;
    logic cal_en;
    logic[15:0] sad;
    logic sad_val;

    assign din=din_array;
    assign refi=ref_array;

    clocking cb_tb@(posedge clk);
    default input #1ns output #1ns;
    output din_array;
    output ref_array;
    output cal_en;
    input sad_val;
    input sad;
    endclocking :cb_tb

    clocking cb_mon@(posedge clk);
    default input #1ns output #1ns;
    input din;
    input refi;
    input cal_en;
    input sad_val;
    input sad;
    endclocking :cb_mon

    modport  tb (
    input clk,rstn,
    clocking cb_tb
    );
endinterface :ios

typedef virtual ios.tb vxio_tb;
typedef virtual ios vxio_mon;