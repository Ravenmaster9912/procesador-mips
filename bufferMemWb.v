`timescale 1ns/1ns

module MEM_WB_Buffer(
    input clk,
    input [31:0] rdRam_in,
    input [31:0] addRam_in,
    input [31:0] wDestFinal_in,
    output reg [31:0] rdRam_out,
    output reg [31:0] addRam_out,
    output reg [31:0] wDestFinal_out
);

always @(posedge clk) begin
    rdRam_out <= rdRam_in;
    addRam_out <= addRam_in;
    wDestFinal_out <= wDestFinal_in;
end

endmodule