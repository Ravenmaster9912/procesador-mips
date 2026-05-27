`timescale 1ns/1ns

module RAM (
    input [31:0] DatosE,
    input [4:0] DirRam,
    input WE,
    input RE,
    output reg [31:0] datoSalida
);
    
reg [31:0] mem [0:63];

always @* begin
    if(WE) begin
        mem[DirRam] = DatosE;
    end
    else if(RE)
    begin
        datoSalida = mem[DirRam];
    end
    
end

endmodule
