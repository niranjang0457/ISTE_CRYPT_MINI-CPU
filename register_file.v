module register_file (
  input clk,
  input rst,
  input write_en,
  input [3:0] w_reg,
  input [7:0] w_data,
  input [3:0] r_reg1,
  input [3:0] r_reg2,
  output [7:0] r_data1,
  output [7:0] r_data2
);

  reg [7:0] reg_array [0:13];
  integer i;

  assign r_data1 = reg_array[r_reg1];
  assign r_data2 = reg_array[r_reg2];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      for (i = 0; i < 14; i = i + 1) begin
        reg_array[i] <= 0;
      end
    end else if (write_en) begin
      reg_array[w_reg] <= w_data;
    end
  end
endmodule
