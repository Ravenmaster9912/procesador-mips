`timescale 1ns/1ns

module ALU_control(
    input [5:0] funct,
    input [2:0] OpUcontrol,
    output reg [2:0]result
);

always @* begin
    if(OpUcontrol == 3'b000)
    begin
        case(funct)
            6'b100000: //add
            begin
                result = 3'b011;
            end
            6'b100010: //sub
            begin
                result = 3'b100;
            end
            6'b100100: //and
            begin
                result = 3'b001;
            end
            6'b100101: //or
            begin
                result = 3'b010;
            end
            6'b101010: //Set on less than
            begin
                result = 3'b101;
            end
            /*6'b100110: //Xor
            begin
                result = 3'b101;
            end
            6'b100111: //Nor
            begin
                result = 3'b110;
            end
            default: begin
                result = 0;
            end*/
            6'b011000: //Mult
            begin
                result = 3'b110;
            end
            6'b011010: //Div
            begin
                result = 3'b111;
            end
            6'b000000: //NOP
            begin
                result = 0;
            end
        endcase
    end
    if(OpUcontrol == 3'b001)
    begin
        
        result = 3'b011;
         
    end
    if(OpUcontrol == 3'b010)
    begin
        
        result = 3'b011;
         
    end
    if(OpUcontrol == 3'b011)
    begin
        
        result = 3'b011;
         
    end
        if(OpUcontrol == 3'b011)
    begin
        
        result = 3'b100;
         
    end
end
endmodule
