`timescale 1ns/1ps
module c_dff_tb(  );
reg  d,rstn, clk;
wire q0,q1,q2  ;
c_dff u_c_dff (
    .clk(clk),
    .rstn(rstn),
    .d(d),
    .q0(q0),
    .q1(q1),
    .q2(q2)
  );
always #5.0 begin
    clk=~clk;
end    
initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, c_dff_tb);
   clk=0;rstn=1;
   d=1;
   #20;
   rstn=0;
   #30;
   d=0;
   #20;
   d=1;
   $finish();
end

endmodule