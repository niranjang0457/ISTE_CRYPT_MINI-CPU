`include "defines.vh"

module control_unit (
  input [3:0] opcode,
  input [3:0] r1,
  input [3:0] r2,
  input [3:0] r3,
  output reg [3:0] r_reg1,
  output reg [3:0] r_reg2,
  output reg [3:0] w_reg,
  output reg write_en,
  output reg [2:0] alu_op,
  output reg is_ldb,
  output reg is_mvr,
  output reg mux_new_data_out,
  output reg mux_processor_stat_data_out,
  output reg mux_new_processor_stat
);

  always @(*) begin
    r_reg1 = 0;
    r_reg2 = 0;
    w_reg = 0;
    write_en = 0;
    alu_op = 0;
    is_ldb = 0;
    is_mvr = 0;
    mux_new_data_out = 0;
    mux_processor_stat_data_out = 0;
    mux_new_processor_stat = 0;

    case (opcode)
      `MVR: begin
        r_reg1 = r1;
        w_reg = r2;
        write_en = 1;
        is_mvr = 1;
      end
      `LDB: begin
        w_reg = r1;
        write_en = 1;
        is_ldb = 1;
      end
      `STB: begin
        r_reg1 = r1;
        mux_new_data_out = 1;
      end
      `RDS: begin
        mux_processor_stat_data_out = 1;
      end
      `NOT: begin
        r_reg1 = r1;
        w_reg = r2;
        alu_op = `ALU_NOT;
        write_en = 1;
        mux_new_processor_stat = 1;
      end
      `AND: begin
        r_reg1 = r2;
        r_reg2 = r3;
        w_reg = r1;
        alu_op = `ALU_AND;
        write_en = 1;
        mux_new_processor_stat = 1;
      end
      `ORA: begin
        r_reg1 = r2;
        r_reg2 = r3;
        w_reg = r1;
        alu_op = `ALU_ORA;
        write_en = 1;
        mux_new_processor_stat = 1;
      end
      `ADD: begin
        r_reg1 = r2;
        r_reg2 = r3;
        w_reg = r1;
        alu_op = `ALU_ADD;
        write_en = 1;
        mux_new_processor_stat = 1;
      end
      `SUB: begin
        r_reg1 = r2;
        r_reg2 = r3;
        w_reg = r1;
        alu_op = `ALU_SUB;
        write_en = 1;
        mux_new_processor_stat = 1;
      end
      `XOR: begin
        r_reg1 = r2;
        r_reg2 = r3;
        w_reg = r1;
        alu_op = `ALU_XOR;
        write_en = 1;
        mux_new_processor_stat = 1;
      end
      `INC: begin
        r_reg1 = r2;
        w_reg = r1;
        alu_op = `ALU_INC;
        write_en = 1;
        mux_new_processor_stat = 1;
      end
    endcase
  end
endmodule

