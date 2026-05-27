`timescale 1ns/1ns

module EX_MEM_Buffer(
    input clk,
    input [31:0] pc_shift_plus_in,
    input zeroFlag_in,
    input [31:0] aluRes_in,
    input [31:0] rd2Mux_in,
    input [31:0] wDestMux_in,
    output reg [31:0] pc_shift_plus_out,
    output reg [31:0] zeroFlag_out,
    output reg [31:0] aluRes_out,
    output reg [31:0] rd2Mux_out,
    output reg [31:0] wDestMux_out
);

always @(posedge clk) begin
    pc_shift_plus_out <= pc_shift_plus_out;
    zeroFlag_out <= zeroFlag_in;
    aluRes_out <= aluRes_in;
    rd2Mux_out <= rd2Mux_in;
    wDestMux_out <= wDestMux_in;
end
endmodule