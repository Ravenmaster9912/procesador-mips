`timescale 1ns/1ns

module ALU (
    input [31:0]Ope1,
    input [31:0]Ope2,
    input [2:0]AluOp,
    output reg [31:0]Resultado,
    output reg ZeroFlag
);
    
always @* begin
    case (AluOp)
        3'b001: begin //AND
            Resultado = Ope1 & Ope2; 
        end
        3'b010: begin //OR
            Resultado = Ope1 | Ope2; 
        end
        3'b011: begin //SUMA
            Resultado = Ope1 + Ope2; 
        end
        3'b100: begin //RESTA
            Resultado = Ope1 - Ope2; 
        end
        3'b101: begin //MAYOR QUE
            Resultado = Ope1 > Ope2 ? 1 : 0; 
        end
        /*3'b101: begin //XOR
            Resultado = Ope1 ^ Ope2;
        end
        3'b110: begin //NOR
            Resultado = ~(Ope1 | Ope2); 
        end
        default: begin
            Resultado = 0;
            end*/
         3'b110: begin // Multiplicacion
            Resultado = Ope1 * Ope2;
         end
         3'b111: begin // Division
            Resultado = Ope1 / Ope2;
         end
         3'b000: begin //NOP
            Resultado = 0;
         end

    endcase

    if (Resultado == 32'b00000000000000000000000000000000)
            ZeroFlag = 1'b1;
    else
            ZeroFlag = 1'b0;
end
endmodule

