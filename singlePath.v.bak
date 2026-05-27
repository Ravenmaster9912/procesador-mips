`timescale 1ns/1ns

module SinglePath();

reg clk_sp;

///////cables//////////

//cables MuxPc
wire [31:0] muxToPCW;

//cables PC
wire [31:0] pcW;

//cables instMem
wire [31:0] instMemOut;

//cables add
wire [31:0] addOut;

//cables bufferIfId
wire [31:0] sumaIf;
wire [31:0] instruccionIf;

//cables de control
wire rdToMux;
wire branchToMux;
wire mrToRam;
wire mtrMux;
wire [2:0] aOpToAc;
wire mwToRam;
wire aSrcToMux;
wire rwToBR;
wire AluSrcToMux;

//cables BR
wire [31:0] rd1W;
wire [31:0] rd2W;

//cables sign ext
wire [31:0] SignExtW;

//cables bufferIdEX
wire [31:0] sumaId;
wire [31:0] rd1Id;
wire [31:0] rd2Id;
wire [31:0] signExtId;
wire [31:0] wdes1Id;
wire [31:0] wdes2Id;

//cables shift left
wire [31:0] shiftLeftW;

//cables mux Write dest
wire [31:0] muxToEx;

//cables mux reg dst
wire [31:0] muxRdToAlu;

//cables addResult
wire [31:0] addResW;

//cables aluctrl
wire [2:0] AcToAlu;

//cables ALU
wire zeroFW;
wire [31:0] AluOutW;

//cables Buffer Ex/Mem
wire [31:0] pcShiftPlusW;
wire zeroFOutW;
wire [31:0] aluResOutW;
wire [31:0] rd2WOut;
wire [31:0] muxEx;

//cables memdata
wire [31:0] rdMemD;

// buffer Mem/wb
wire [31:0] rdMemDOut;
wire [31:0] addExOut;
wire [31:0] muxExToBr;

// cables muxTobr
wire [31:0] muxDataToBr;

//cables ram
wire [31:0] ramToMem;

///////////////modulos////////////
mux2_1 muxToPc(
    .sel(branchToMux & zeroFOutW),
    .A(addOut),
    .B(pcShiftPlusW),
    .C(muxToPCW)
);

PC pc(
    .clk(clk_sp),
    .pc_in(muxToPCW),
    .pc_out(pcW)
);

Add add(
    .dato1(pcW),
    .dato2(4'b0100),
    .suma(addOut)
);

InstMem im(
    .ReadAdd(pcW),
    .instruccion(instMemOut)
);

IF_ID_Buffer idIdB(
    .clk(clk_sp),
    .pc_plus_4_in(addOut),
    .instruction_in(instMemOut),
    .pc_plus_4_out(sumaIf),
    .instruction_out(instruccionIf)
);

Banco br(
    .DL1(instMemOut[25:21]),
    .DL2(instMemOut[20:16]),
    .DE(muxEx),
    .Dato(muxDataToBr),
    .WE(rwToBR),
    .op1(rd1W),
    .op2(rd2W)
);

SignExtend SigExt(
    .in(instMemOut[15:0]),
    .out(SignExtW)
);

ID_EX_Buffer idExB(
    .clk(clk_sp),
    .suma_pc_in(sumaIf),
    .rd1_in(rd1W),
    .rd2_in(rd2W),
    .signE_in(SignExtW),
    .wDest0_in(instMemOut[20:16]),
    .wDest1_in(instMemOut[15:11]),
    .suma_pc_out(sumaId),
    .rd1_out(rd1Id),
    .rd2_out(rd2Id),
    .signE_out(signExtId),
    .wDest0_out(wdes1Id),
    .wDest1_out(wdes2Id)
);

ShiftLeft2 sh_2(
    .in(signExtId),
    .out(shiftLeftW)
);

mux2_1 muxIdMiddle(
    .sel(aSrcToMux),
    .A(rd1Id),
    .B(rd2Id),
    .C(muxRdToAlu)
);

mux2_1 muxIdDown(
    .sel(rdToMux),
    .A(wdes1Id),
    .B(wdes2Id),
    .C(muxToEx)
);

Add addRes(
    .dato1(sumaId),
    .dato2(shiftLeftW),
    .suma(addResW)
);

U_control uc(
    .OpCode(instMemOut[31:26]),
    .RegDst(rdToMux),
    .Branch(branchToMux),
    .MemRead(mrToRam),
    .MemtoReg(mtrMux),
    .ALUOp(aOpToAc),
    .MemWrite(mwToRam),
    .ALUSrc(aSrcToMux),
    .RegWrite(rwToBR)
);

ALU_control ac (
    .funct(signExtId),
    .OpUcontrol(aSrcToMux),
    .result(AcToAlu)
);

ALU alu(
    .Ope1(rd1Id),
    .Ope2(muxRdToAlu),
    .AluOp(aSrcToMux),
    .Resultado(AluOutW),
    .ZeroFlag(zeroFW)
);

EX_MEM_Buffer exMemB(
    .clk(clk_sp),
    .pc_shift_plus_in(addResW),
    .zeroFlag_in(zeroFW),
    .aluRes_in(AluOutW),
    .rd2Mux_in(rd2Id),
    .wDestMux_in(muxToEx),
    .pc_shift_plus_out(pcShiftPlusW),
    .zeroFlag_out(zeroFOutW),
    .aluRes_out(aluResOutW),
    .rd2Mux_out(rd2WOut),
    .wDestMux_out(muxEx)
);

RAM ram(
    .DatosE(rd2WOut),
    .DirRam(aluResOutW),
    .WE(mwToRam),
    .RE(mrToRam),
    .datoSalida(ramToMem)
);

MEM_WB_Buffer memWbB(
    .clk(clk_sp),
    .rdRam_in(ramToMem),
    .addRam_in(aluResOutW),
    .wDestFinal_in(muxEx),
    .rdRam_out(rdMemDOut),
    .addRam_out(addExOut),
    .wDestFinal_out(muxExToBr)
);

mux2_1 muxMemTobr(
    .sel(mtrMux),
    .A(rdMemDOut),
    .B(addExOut),
    .C(muxDataToBr)
);
always #50 clk_sp= ~clk_sp;

initial begin
    clk_sp = 0;
    
    #100;
    $stop;
end


/*
 input [5:0] funct,
    input [2:0] OpUcontrol,
    output reg [2:0]result
*/

endmodule