`timescale 1ns/1ns

module ID_EX_Buffer(
    input clk,
    input [31:0] suma_pc_in,
    input [31:0] rd1_in,
    input [31:0] rd2_in,
    input [31:0] signE_in,
    input [31:0] wDest0_in,
    input [31:0] wDest1_in,
    output reg [31:0] suma_pc_out,
    output reg [31:0] rd1_out,
    output reg [31:0] rd2_out,
    output reg [31:0] signE_out,
    output reg [31:0] wDest0_out,
    output reg [31:0] wDest1_out
);

always @(posedge clk) begin
    suma_pc_out <= suma_pc_in;
    rd1_out <= rd1_in;
    rd2_out <= rd2_in;
    signE_out <= signE_in;
    wDest0_out <= wDest0_in;
    wDest1_out <= wDest1_in;
end
    endmodule