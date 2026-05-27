`timescale 1ns/1ns

module InstMem(
    input [31:0] ReadAdd,
    output reg [31:0] instruccion
);

reg [7:0] InMem [0:31];

always @*
begin
    //if(InMem[ReadAdd] != 0)
        //begin
        instruccion = {InMem[ReadAdd], InMem[ReadAdd + 1], InMem[ReadAdd + 2], InMem[ReadAdd + 3]};
        //end
end


endmodule