module sad_cal (
    clk,
    rstn,
    din,
    refi,
    cal_en,
    sad,
    sad_val
);
    input wire clk;
    input wire rstn;
    input wire [2047:0] din;
    input wire [2047:0] refi;
    input wire cal_en;

    output reg [15:0] sad;
    output reg sad_val;

    reg [5:0] sad_val_d;

    wire [7:0] din_array [15:0][15:0];
    wire [7:0] ref_array [15:0][15:0];

    always @(posedge clk or negedge rstn) begin
        if(!rstn)begin
            sad_val_d<='b0;
        end else 
            sad_val_d<={sad_val_d[4:0],sad_val};    
    end

   
   generate
    genvar i,j;
     for (j = 0; j <=15; j = j + 1) begin
        for(i=0;i<=15;i=i+1)begin
            assign din_array[j][i]=din[j*128+i*8+:8];
            assign ref_array[j][i]=refi[j*128+i*8+:8];
            end
     end
   endgenerate
    
    reg [8:0] diff[15:0][15:0];
    
    generate
    genvar x,y;
    for (y = 0; y <=15; y = y + 1) begin
        for(x=0;x<=15;x=x+1)begin
         always @(posedge clk or negedge rstn) begin
        if(!rstn)
        diff[y][x]<='b0;
        else if(sad_val_d[0])
            diff[y][x]<={1'b0,din_array[y][x]}-{1'b0,ref_array[y][x]}; 
            end
            end       
    end
    endgenerate
   
    reg [7:0] abs[15:0][15:0];

    generate
        genvar k,z;
        for(z=0;z<=15;z=z+1)begin
            for(k=0;k<=15;k=k+1)begin
             always @(posedge clk or negedge rstn) begin
                 if(!rstn)
                 abs[z][k]<='b0;
                 else if(sad_val_d[1])
                 abs[z][k]<=(diff[z][k][8])?((~{diff[z][k][7:0]})+'b1):diff[z][k][7:0];
                 end
        end       
    end
    endgenerate

reg     [9 : 0]  acc_4x16[0:15][0:3];

generate
genvar  y0, x0;
for(y0=0; y0<=15; y0=y0+1) begin 
    for(x0=0; x0<=3; x0=x0+1) begin 
        always @(posedge clk or negedge rstn)
        if(~rstn)
            acc_4x16[y0][x0]    <= 'd0;       
        else if(sad_val_d[2])
            acc_4x16[y0][x0]    <= {2'b0, abs[y0][4*x0 + 0]} + {2'b0, abs[y0][4*x0 + 1]} 
                                 + {2'b0, abs[y0][4*x0 + 2]} + {2'b0, abs[y0][4*x0 + 3]};
    end
end
endgenerate


reg     [11 : 0]  acc_4x4[0:3][0:3];

generate
genvar  y1, x1;
for(y1=0; y1<=3; y1=y1+1) begin 
    for(x1=0; x1<=3; x1=x1+1) begin 
        always @(posedge clk or negedge rstn)
        if(~rstn)
            acc_4x4[y1][x1] <= 'd0;       
        else if(sad_val_d[3])
            acc_4x4[y1][x1] <= {2'b0, acc_4x16[y1*4 + 0][x1]} + {2'b0, acc_4x16[y1*4 + 1][x1]}
                             + {2'b0, acc_4x16[y1*4 + 2][x1]} + {2'b0, acc_4x16[y1*4 + 3][x1]};
    end
end
endgenerate

reg     [13 : 0]  acc_1x4[0:3];

generate    
genvar  y2;
for(y2=0; y2<=3; y2=y2+1) begin : acc2
    always @(posedge clk or negedge rstn)
    if(~rstn)
        acc_1x4[y2] <= 'd0;
    else if(sad_val_d[4])
        acc_1x4[y2] <= {2'b0, acc_4x4[y2][0]} + {2'b0, acc_4x4[y2][1]}
                     + {2'b0, acc_4x4[y2][2]} + {2'b0, acc_4x4[y2][3]};
end
endgenerate


always @(posedge clk or negedge rstn)
if(~rstn)
    sad <= 'd0;
else if(sad_val_d[5])
    sad <= {2'b0, acc_1x4[0]} + {2'b0, acc_1x4[1]} + {2'b0, acc_1x4[2]} + {2'b0, acc_1x4[3]};

always @(posedge clk or negedge rstn)
if(~rstn)
    sad_val <= 1'b0;
else
    sad_val <= sad_val_d[5];




endmodule