`timescale 1ns/1ns

module IF_ID_Buffer(
    input clk,
    input [31:0] pc_plus_4_in,  // PC + 4 desde la etapa Fetch
    input [31:0] instruction_in,  // Instrucción desde la memoria
    output reg [31:0] pc_plus_4_out,
    output reg [31:0] instruction_out
);
    always @(posedge clk) begin
        pc_plus_4_out <= pc_plus_4_in;
        instruction_out <= instruction_in;
    end
endmodule