`include "defines.vh"

module cpu_top (
  input clk,
  input rst_n,
  output [7:0] out
);

  wire rst = ~rst_n;

  reg [7:0] pc;
  always @(posedge clk or posedge rst) begin
    if (rst) begin
      pc <= 0;
    end else begin
      pc <= pc + 1;
    end
  end

  wire [15:0] inst_word;
  instruction_memory ROM (
    .clk(clk),
    .addr(pc),
    .inst_out(inst_word)
  );

  wire [3:0] opcode = inst_word[15:12];
  wire [3:0] r1 = inst_word[11:8];
  wire [3:0] r2 = inst_word[7:4];
  wire [3:0] r3 = inst_word[3:0];
  wire [7:0] in_data = inst_word[7:0];

  wire write_en;
  wire is_ldb;
  wire is_mvr;
  wire mux_new_data_out;
  wire mux_processor_stat_data_out;
  wire mux_new_processor_stat;
  wire [2:0] alu_op_ctrl;
  wire [3:0] r_reg1;
  wire [3:0] r_reg2;
  wire [3:0] w_reg;

  control_unit CU (
    .opcode(opcode),
    .r1(r1),
    .r2(r2),
    .r3(r3),
    .r_reg1(r_reg1),
    .r_reg2(r_reg2),
    .w_reg(w_reg),
    .write_en(write_en),
    .alu_op(alu_op_ctrl),
    .is_ldb(is_ldb),
    .is_mvr(is_mvr),
    .mux_new_data_out(mux_new_data_out),
    .mux_processor_stat_data_out(mux_processor_stat_data_out),
    .mux_new_processor_stat(mux_new_processor_stat)
  );

  wire [7:0] r_d1;
  wire [7:0] r_d2;
  wire [7:0] alu_out;
  wire alu_c;

  wire [7:0] write_data = is_ldb ? in_data : (is_mvr ? r_d1 : alu_out);

  register_file RF (
    .clk(clk),
    .rst(rst),
    .write_en(write_en),
    .w_reg(w_reg),
    .w_data(write_data),
    .r_reg1(r_reg1),
    .r_reg2(r_reg2),
    .r_data1(r_d1),
    .r_data2(r_d2)
  );

  alu ALU (
    .in1(r_d1),
    .in2(r_d2),
    .op(alu_op_ctrl),
    .out(alu_out),
    .c(alu_c)
  );

  reg [7:0] data_out;
  reg processor_stat;

  assign out = data_out;

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      data_out <= 0;
      processor_stat <= 0;
    end else begin
      if (mux_new_processor_stat) begin
        processor_stat <= alu_c;
      end

      if (mux_processor_stat_data_out) begin
        data_out <= {7'b0, processor_stat};
      end else if (mux_new_data_out) begin
        data_out <= r_d1;
      end
    end
  end

endmodule
