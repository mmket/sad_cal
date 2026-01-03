`timescale 1ns/10ps

module tb();

parameter   cyc_time    = 10.0;

reg clk;
reg rstn;
reg [7:0] din[15:0][15:0];
reg [7:0] refi[15:0][15:0];

reg [2047:0] din_w;
reg [2047:0] ref_w;

reg cal_en;

reg [15:0] sad_dut;
reg sad_val_dut;

wire [15:0] sad;
wire [15:0] sad_vld_golden;
wire sad_golden ;
reg ref_cal;

integer y;
integer x;

reg [7:0] rand_val;
reg [15:0] test_cnt;

always#(cyc_time/2) clk=~clk;

initial begin
  $dumpfile("fsh_chk.vcd");   
  $dumpvars(0, tb);  

  clk=0;
  rstn=1;
  cal_en=1;

  for(y=0;y<=15;y=y+1)begin
    for(x=0;x<=15;x=x+1)begin
        din[y][x]=0;
        refi[y][x]=0;   
        end
  end 
  @(posedge clk); #1;

  for(y=0; y<=15; y=y+1) begin
        for(x=0; x<=15; x=x+1) begin
            din[y][x] = 8'hff;
            refi[y][x] = 8'hff;
        end
    end
    @(posedge clk); #1;
      
       for(y=0; y<=15; y=y+1) begin
        for(x=0; x<=15; x=x+1) begin
            din[y][x] = 8'hff;
            refi[y][x] = 8'h00;
        end
    end
    @(posedge clk); #1;

      $display("Info: Do random test_0.");
    //-- random test 0: more cal_en, less idle
    for(test_cnt=0; test_cnt <=1; test_cnt=test_cnt+1) begin
        rand_val    = $random() % 256;
        for(y=0; y<=15; y=y+1) begin
            for(x=0; x<=15; x=x+1) begin
                din[y][x] = $random() % 256;
                refi[y][x] = $random() % 256;
            end
        end

        if(rand_val<=16) begin
            cal_en = 0;
        end else begin
            cal_en = 1;
        end 
  end
   $display("Info: sad_cal sim pass.");
    $finish();
  end

    generate    
genvar  y0, x0;
for(y0=0; y0<=15; y0=y0+1) begin
    for(x0=0; x0<=15; x0=x0+1) begin
        assign  din_w[(y0*16*8 + x0*8) +: 8] = din[y0][x0];
        assign  ref_w[(y0*16*8 + x0*8) +: 8] = refi[y0][x0];
    end
end
endgenerate

ios.io(.clk(clk),.rstn(rstn));

sad_model #(.DWIDTH(8), .PIPE_STAGE(5)) u_sad_model(
    .din        (din_w      ),
    .refi        (ref_w      ),
    .cal_en     (cal_en     ),

    .sad        (sad_golden ),
    .sad_vld    (sad_vld_golden),

    .clk        (clk        ),
    .rstn       (rstn       ) 
);

sad_cal  u_sad_cal(
    .din        (din_w      ),
    .refi       (ref_w      ),
    .cal_en     (cal_en     ),

    .sad        (sad        ),
    .sad_val    (sad_vld    ),

    .clk        (clk        ),
    .rstn       (rstn       ) 
);

test u_test(.io(io));

always @(posedge clk or negedge rstn)
if(~rstn) begin

end else if(sad_vld_golden) begin
    if((sad_vld_golden !== sad_vld) || (sad_golden !== sad)) begin
        #1;
        $display("Info: sad_cal sim fail.");
        $finish();
    end
end

endmodule