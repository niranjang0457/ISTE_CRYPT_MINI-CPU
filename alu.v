`include "defines.vh"

module alu (
  input [7:0] in1,
  input [7:0] in2,
  input [2:0] op,
  output reg [7:0] out,
  output reg c
);

  reg [8:0] temp;

  always @(*) begin
    out = 0;
    c = 0;
    temp = 0;

    case (op)
      `ALU_NOT: begin
        out = ~in1;
        c = 0;
      end
      `ALU_AND: begin
        out = in1 & in2;
        c = 0;
      end
      `ALU_ORA: begin
        out = in1 | in2;
        c = 0;
      end
      `ALU_ADD: begin
        temp = {1'b0, in1} + {1'b0, in2};
        out = temp[7:0];
        c = temp[8];
      end
      `ALU_SUB: begin
        out = in1 - in2;
        c = (in1 < in2) ? 1'b1 : 1'b0;
      end
      `ALU_XOR: begin
        out = in1 ^ in2;
        c = 0;
      end
      `ALU_INC: begin
        temp = {1'b0, in1} + 1'b1;
        out = temp[7:0];
        c = temp[8];
      end
      default: begin
        out = 0;
        c = 0;
      end
    endcase
  end
endmodule
