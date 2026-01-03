module tb_and ( );
reg a,b;
wire y  ;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, tb_and);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    $finish();
end

c_and u_c_and(
   .a   (a),
   .b   (b),
   .y   (y)
);

endmodule

