module instruction_memory (
  input clk,
  input [7:0] addr,
  output [15:0] inst_out
);

  reg [15:0] rom [0:255];
  integer i;

  initial begin
    for (i = 0; i < 256; i = i + 1) begin
      rom[i] = 16'h0000;
    end

    rom[0]  = 16'h11AA;
    rom[1]  = 16'h1255;
    rom[2]  = 16'h130F;
    rom[3]  = 16'h14F0;
    rom[4]  = 16'h2100;
    rom[5]  = 16'h0160;
    rom[6]  = 16'h8170;
    rom[7]  = 16'h9812;
    rom[8]  = 16'hA912;
    rom[9]  = 16'h2900;
    rom[10] = 16'hBA13;
    rom[11] = 16'h2A00;
    rom[12] = 16'hCB12;
    rom[13] = 16'hDC12;
    rom[14] = 16'hE160;
    rom[15] = 16'h2100;
    rom[16] = 16'h15FF;
    rom[17] = 16'hE250;
    rom[18] = 16'h3000;
    rom[19] = 16'h1380;
    rom[20] = 16'h1440;
    rom[21] = 16'hB334;
    rom[22] = 16'h2300;
    rom[23] = 16'h8350;
    rom[24] = 16'h2500;
  end

  assign inst_out = rom[addr];

endmodule
