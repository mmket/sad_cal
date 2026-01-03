module tb_counter;

reg clk;
reg rstn;
reg en;          
reg dir;         

wire [3:0] cnt;  
counter U_counter(
    .rstn (rstn),
    .clk (clk),
    .en (en),
    .cnt (cnt)
);

localparam clk_cyc = 10;
always #(clk_cyc/2) clk=~clk;

initial begin
    $dumpfile("tb_counter.vcd");
    $dumpvars(0, tb_counter);
end

initial begin
    clk = 0; rstn = 0; en = 0; dir = 0;
    @(posedge clk);
    repeat(5) @(posedge clk);
    rstn = 1;
    repeat(5) @(negedge clk);
    en = 1;
    repeat(5) @(negedge clk);
    en = 0;
    repeat(1) @(negedge clk);
    en = 1;
    repeat(1) @(negedge clk);
    en = 0;
    repeat(2) @(negedge clk);
    en = 1;
    repeat(2) @(negedge clk);
    en = 0;
    repeat(3) @(negedge clk);
    en =1;
    $finish();
end

endmodule
