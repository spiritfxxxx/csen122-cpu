`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Santa Clara University
// Engineer: Terence Zhou
//
// Create Date:
// Design Name: Final Project
// Module Name: project
// Project Name: project
// Target Devices:
// Tool Versions:
// Description: Implements project CPU
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module CPU(clk, reset);
  input clk, reset;





  // ==========================================================================================
  // 1. CPU IF STAGE
  // ==========================================================================================
  wire [31:0] if_inst, if_pc, if_pc_next;
  wire [31:0] id_inst, id_pc;

  PC pc (
    .clk(clk),
    .reset(reset),
    .pcIn(if_pc_next),
    .pcOut(if_pc)
  );

  // increment PC
  wire go_branch;
  assign go_branch = (ex_branchZ && mem_z) || (ex_branchN && mem_n) || mem_jumpMem;
  assign if_pc_next = go_branch ? (mem_jumpMem ? mem_alu_res : ex_rs_mem) : (if_pc + 32'b1);

  // run instruction memory
  instMem imem (
    .clk(clk),
    .address(if_pc),
    .inst(if_inst)
  );

  // run IF/ID pipeline
  if_id ifid (
    .clk(clk),
    .reset(reset),
    .instIn(if_inst),
    .pcIn(if_pc),
    .instOut(id_inst),
    .pcOut(id_pc)
  );





  // ==========================================================================================
  // 2. CPU ID STAGE
  // ==========================================================================================
  wire [3:0] id_opcode = id_inst[31:28];
  wire [5:0] id_rd_num = id_inst[27:22];
  wire [5:0] id_rs_num = id_inst[21:16];
  wire [5:0] id_rt_num = id_inst[15:10];
  wire id_regWrt, id_memRd, id_memWrt, id_memToReg;
  wire id_aluSrc, id_branchZ, id_branchN, id_jumpMem;
  wire id_add, id_neg, id_sub;

  // run control unit
  control control (
    .opcode(id_opcode),
    .regWrt(id_regWrt),
    .memRd(id_memRd),
    .memWrt(id_memWrt),
    .memToReg(id_memToReg),
    .aluSrc(id_aluSrc),
    .branchZ(id_branchZ),
    .branchN(id_branchN),
    .jumpMem(id_jumpMem),
    .add(id_add),
    .neg(id_neg),
    .sub(id_sub)
  );

  // run register file
  wire wb_regWrt;
  wire [5:0] wb_rd_num;
  wire [31:0] wb_data;
  wire [31:0] id_rs_mem, id_rt_mem;

  regFile regfile (
    .clk(clk),
    .wrt(wb_regWrt),
    .rd(wb_rd_num),
    .rs(id_rs_num),
    .rt(id_rt_num),
    .dataIn(wb_data),
    .rsOut(id_rs_mem),
    .rtOut(id_rt_mem)
  );

  // run immediate generation
  wire [31:0] id_imm;
  immGen immgen (
    .inst(id_inst),
    .immOut(id_imm)
  );

  // run ID/EX pipeline
  wire [31:0] ex_pc, ex_rs_mem, ex_rt_mem, ex_imm;
  wire [5:0] ex_rd_num, ex_rs_num, ex_rt_num;
  wire ex_regWrt, ex_memRd, ex_memWrt, ex_memToReg;
  wire ex_aluSrc, ex_branchZ, ex_branchN, ex_jumpMem;
  wire ex_add, ex_neg, ex_sub;

  id_ex idex (
    .clk(clk), .reset(reset),
    .pcIn(id_pc), .rsMemIn(id_rs_mem), .rtMemIn(id_rt_mem), .immIn(id_imm),
    .rdIn(id_rd_num), .rsIn(id_rs_num), .rtIn(id_rt_num),
    .regWrtIn(id_regWrt), .memRdIn(id_memRd), .memWrtIn(id_memWrt), .memToRegIn(id_memToReg),
    .aluSrcIn(id_aluSrc), .branchZIn(id_branchZ), .branchNIn(id_branchN), .jumpMemIn(id_jumpMem),
    .addIn(id_add), .negIn(id_neg), .subIn(id_sub),

    .pcOut(ex_pc), .rsMemOut(ex_rs_mem), .rtMemOut(ex_rt_mem), .immOut(ex_imm),
    .rdOut(ex_rd_num), .rsOut(ex_rs_num), .rtOut(ex_rt_num),
    .regWrtOut(ex_regWrt), .memRdOut(ex_memRd), .memWrtOut(ex_memWrt), .memToRegOut(ex_memToReg),
    .aluSrcOut(ex_aluSrc), .branchZOut(ex_branchZ), .branchNOut(ex_branchN), .jumpMemOut(ex_jumpMem),
    .addOut(ex_add), .negOut(ex_neg), .subOut(ex_sub)
  );





  // ==========================================================================================
  // 3. CPU EX STAGE
  // ==========================================================================================
  wire [31:0] alu_b, ex_alu_res;
  wire ex_z, ex_n;

  // ALU source (register or immediate)
  assign alu_b = ex_aluSrc ? ex_imm : ex_rt_mem;

  ALU alu (
    .A(ex_rs_mem),
    .B(alu_b),
    .add(ex_add),
    .neg(ex_neg),
    .sub(ex_sub),
    .out(ex_alu_res),
    .Z(ex_z),
    .N(ex_n)
  );

  // run EX/MEM pipeline
  wire [31:0] mem_alu_res, mem_rt_mem;
  wire [5:0] mem_rd_num;
  wire mem_regWrt, mem_memRd, mem_memWrt, mem_memToReg;
  wire mem_z, mem_n;
  wire mem_branchZ, mem_branchN, mem_jumpMem;

  ex_mem exmem (
    .clk(clk), .reset(reset),
    .aluResIn(ex_alu_res), .rtMemIn(ex_rt_mem), .rdIn(ex_rd_num),
    .regWrtIn(ex_regWrt), .memRdIn(ex_memRd), .memWrtIn(ex_memWrt), .memToRegIn(ex_memToReg),
    .zeroIn(ex_z), .negIn(ex_n),
    .branchZIn(ex_branchZ), .branchNIn(ex_branchN), .jumpMemIn(ex_jumpMem),

    .aluResOut(mem_alu_res), .rtMemOut(mem_rt_mem), .rdOut(mem_rd_num),
    .regWrtOut(mem_regWrt), .memRdOut(mem_memRd), .memWrtOut(mem_memWrt), .memToRegOut(mem_memToReg),
    .zeroOut(mem_z), .negOut(mem_n),
    .branchZOut(mem_branchZ), .branchNOut(mem_branchN), .jumpMemOut(mem_jumpMem)
  );





  // ==========================================================================================
  // 4. CPU MEM STAGE
  // ==========================================================================================
  wire [31:0] mem_data_res;

  // run data memory
  dataMem datamem (
    .clk(clk),
    .rd(mem_memRd),
    .wrt(mem_memWrt),
    .address(mem_alu_res),
    .dataIn(mem_rt_mem),
    .dataOut(mem_data_res)
  );

  // run MEM/WB pipeline
  wire [31:0] wb_data_res, wb_alu_res;
  wire wb_memToReg;

  mem_wb memwb (
    .clk(clk), .reset(reset),
    .memIn(mem_data_res), .aluResIn(mem_alu_res), .rdIn(mem_rd_num), .regWrtIn(mem_regWrt), .memToRegIn(mem_memToReg),

    .memOut(wb_data_res), .aluResOut(wb_alu_res), .rdOut(wb_rd_num), .regWrtOut(wb_regWrt), .memToRegOut(wb_memToReg)
  );





  // ==========================================================================================
  // 5. CPU WB STAGE
  // ==========================================================================================

  // write back data source (memory or ALU sum)
  assign wb_data = wb_memToReg ? wb_data_res : wb_alu_res;

endmodule