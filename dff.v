module c_dff(
    d,
    rstn,
    clk,
    q0,
    q1,
    q2
);
input wire d;
input wire rstn;
input wire clk;
output reg q0;
output reg q1;
output reg q2;

always @(posedge clk) begin
    q0<=d;
end

always @(posedge clk) begin
    if (!rstn) begin
       q1<=1'b0; 
    end else begin
       q1<=d;   
    end
end

always @(posedge clk) begin
    if (!rstn) begin
       q2<=1'b0; 
    end else begin
       q2<=d;   
    end
end
endmodule