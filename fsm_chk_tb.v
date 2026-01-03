`timescale 1ns/10ps
module tb();
reg clk;
reg rstn;
reg din        ;

parameter clk_cyc=10;

always #(clk_cyc/2) clk=~clk;

initial begin
  $dumpfile("fsh_chk.vcd");   
  $dumpvars(0, tb);         

    clk=1;
    rstn=1;
    repeat(10)@(posedge clk);rstn=0;
    repeat(10)@(posedge clk);rstn=1;
end

initial begin
    din = 1;
    @(posedge rstn);
    repeat(500) @(posedge clk); #1;
    
   
    end


fsh_chk u_mod(
    .din        (din        ),

    .clk        (clk        ),
    .rstn       (rstn       )
);



endmodule

