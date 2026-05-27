`timescale 1ns/1ns

module ShiftLeft2(
    input [31:0] in,     // Entrada de 32 bits
    output [31:0] out    // Salida de 32 bits
);

    assign out = in << 2;  // Desplazamiento lógico a la izquierda

endmodule