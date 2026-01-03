`timescale 1ns/10ps
module tb();
reg clk;
reg rstn;
reg             sob         ;

reg     [5:0]   rand        ;
reg     [3:0]   wait_cyc    ;   
integer         tcnt        ;
parameter clk_cyc=10;

always #(clk_cyc/2) clk=~clk;

initial begin
  $dumpfile("z_scan.vcd");   
  $dumpvars(0, tb);         

    clk=1;
    rstn=1;
    repeat(10)@(posedge clk);rstn=0;
    repeat(10)@(posedge clk);rstn=1;
end

initial begin
    sob = 0;
    @(posedge rstn);
    repeat(5) @(posedge clk); #1;
    
    //--- T0
    sob = 1'b1;
    @(posedge clk); #1;
    sob = 1'b0;

    //--- T1 (back to back)
    repeat(63)  @(posedge clk); #1;
    sob = 1'b1;
    @(posedge clk); #1;
    sob = 1'b0;

    //--- T2 (1T wait)
    repeat(64)  @(posedge clk); #1;
    sob = 1'b1;
    @(posedge clk); #1;
    sob = 1'b0;

    //--- T3 (2T wait)
    repeat(65)  @(posedge clk); #1;
    sob = 1'b1;
    @(posedge clk); #1;
    sob = 1'b0;

    //--- T4 (3T wait)
    repeat(66)  @(posedge clk); #1;
    sob = 1'b1;
    @(posedge clk); #1;
    sob = 1'b0;
     
     repeat(67)  @(posedge clk); #1;
    //--- random test 
    for(tcnt = 0; tcnt <= 1000; tcnt = tcnt + 1) begin
        rand = $random % 64;
        if(rand <= 8)
            wait_cyc = 0;
        else
            wait_cyc = rand;

        $display("Go here at time %0t.", $time);
        
        repeat(wait_cyc)  @(posedge clk); #1;
        sob = 1'b1;
        @(posedge clk); #1;
        sob = 1'b0;

        repeat(63) @(posedge clk);
    end

    repeat(10)  @(posedge clk); #1;
    $display($time, "OK: sim pass.");
    $finish();
end

//--- 2: design instance ---//
wire            zid_vld_dut ;   //dut output
wire    [5:0]   zid_dut     ;
wire            zid_vld_mod ;   //model output
wire    [5:0]   zid_mod     ;

z_scan u_dut(
    .sob        (sob        ),
    .zid        (zid_dut    ),
    .zid_vld    (zid_vld_dut),

    .clk        (clk        ),
    .rstn       (rstn       )
);


z_scan_model u_mod(
    .sob        (sob        ),
    .zid        (zid_mod    ),
    .zid_vld    (zid_vld_mod),

    .clk        (clk        ),
    .rstn       (rstn       )
);

//--- 3: result check ---//

always @(posedge clk or negedge rstn)
if(~rstn) begin

end else begin
    if(zid_vld_dut !== zid_vld_mod) begin
        $display($time, "Error: zid_vld error !");
    end

    if(zid_vld_mod) begin
        if(zid_dut !== zid_mod) begin
            $display($time, "Error: zid error: dut is %2x, ref is %2x .", zid_dut, zid_mod);
        end
    end
end

endmodule

