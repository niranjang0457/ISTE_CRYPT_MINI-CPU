`timescale 1ns / 1ps

module tb_cpu_top;

  reg clk;
  reg rst_n;
  wire [7:0] out;

  cpu_top uut (
    .clk(clk),
    .rst_n(rst_n),
    .out(out)
  );

  always #5 clk = ~clk;

  initial begin
    $dumpfile("sim/tb_cpu_top.vcd");
    $dumpvars(0, tb_cpu_top);

    $display("=========================================================================================");
    $display(" Time(ns) | Reset | PC | Inst Word | Opcode |  R1  |  R2  |  R3  | ALU Out | Output Port");
    $display("=========================================================================================");

    $monitor("%8t |   %b   | %2d |   16'h%h  |   4'h%h |  %h  |  %h  |  %h  |    %h   |     0x%h", 
             $time, rst_n, uut.pc, uut.inst_word, uut.opcode,
             uut.RF.reg_array[1], uut.RF.reg_array[2], uut.RF.reg_array[3],
             uut.ALU.out, out);

    clk = 0;
    rst_n = 0;
    #15;
    rst_n = 1;

    #300;

    $display("=========================================================================================");
    $display("Simulation Complete! Waveform dumped to sim/tb_cpu_top.vcd");
    $display("=========================================================================================");
    $finish;
  end

endmodule
