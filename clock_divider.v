`timescale 1ns/100ps
module clock_divider(rst, clk, clk_out);
input wire rst;
input wire clk;
output reg clk_out;

reg [23:0] count;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        count<=24'h000000;
    end else begin
        if (count<10000000) begin
            count<=count+1;
        end else begin
            count<=24'h000000;
        end
    end
end

always @(posedge clk or posedge rst) begin
    if (rst) begin
        clk_out<=1'b0;
    end else begin
        if (count==4999999 || count==9999999) begin
            clk_out<=~clk_out;
        end else begin
            clk_out<=clk_out;
        end
    end
end
endmodule