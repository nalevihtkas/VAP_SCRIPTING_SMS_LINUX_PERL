#!/bin/bash
# Complex Project : Mini SoC (ALU + FIFO + UART) - nightly regression sign-off
# This script creates ONE input file: soc_delivery.tar.gz
# It is the archive the design team sends you. Everything is inside it.
#
# How to run :  cd Exp10_Complex_Project
#               bash setup_soc.sh
# Then answer the questions in Exp10_Complex_Project_Questions.pdf

mkdir -p soc/rtl soc/old soc/tb soc/golden soc/results soc/reports soc/waves soc/scripts
mkdir -p soc/regress/run1 soc/regress/run2 soc/tmp/old_empty

# ---------------- hidden tool setup file ----------------
cat > soc/.tool_setup << 'EOF'
# Tool setup for the SoC project (private: contains the license server)
setenv LM_LICENSE_FILE 5280@licserver01
setenv PROJECT_ROOT ~/soc
EOF

# ---------------- RTL ----------------
cat > soc/rtl/alu.v << 'EOF'
// ALU rev2
module alu (input [3:0] a, b, input [1:0] op, output reg [3:0] y);
  always @(*)
    case (op)
      2'b00: y = a + b;
      2'b01: y = a - b;
      2'b10: y = a & b;
      default: y = a ^ b;   // rev2: OR changed to XOR
    endcase
endmodule
EOF
cat > soc/old/alu_rev1.v << 'EOF'
// ALU rev1
module alu (input [3:0] a, b, input [1:0] op, output reg [3:0] y);
  always @(*)
    case (op)
      2'b00: y = a + b;
      2'b01: y = a - b;
      2'b10: y = a & b;
      default: y = a | b;
    endcase
endmodule
EOF
cat > soc/rtl/fifo.v << 'EOF'
module fifo (input clk, rst, wr, rd, input [7:0] din,
             output [7:0] dout, output full, empty);
  reg [7:0] mem [0:7];
  reg [3:0] wr_ptr, rd_ptr;
  assign full  = (wr_ptr[2:0] == rd_ptr[2:0]) && (wr_ptr[3] != rd_ptr[3]);
  assign empty = (wr_ptr == rd_ptr);
  assign dout  = mem[rd_ptr[2:0]];
  always @(posedge clk)
    if (rst) begin wr_ptr <= 0; rd_ptr <= 0; end
    else begin
      if (wr && !full)  begin mem[wr_ptr[2:0]] <= din; wr_ptr <= wr_ptr + 1; end
      if (rd && !empty) rd_ptr <= rd_ptr + 1;
    end
endmodule
EOF
cat > soc/rtl/fifo_ctrl.sv << 'EOF'
module fifo_ctrl (input logic clk, rst, full, empty, output logic wr, rd);
  always_ff @(posedge clk) begin
    wr <= !full;
    rd <= !empty;
  end
endmodule
EOF
cat > soc/rtl/uart_tx.v << 'EOF'
module uart_tx (input clk, rst, start, input [7:0] data, output reg tx, output busy);
  reg [3:0] bit_cnt;
  assign busy = (bit_cnt != 0);
  always @(posedge clk)
    if (rst) begin tx <= 1; bit_cnt <= 0; end
    else if (start && !busy) begin tx <= 0; bit_cnt <= 10; end
    else if (busy) bit_cnt <= bit_cnt - 1;
endmodule
EOF
cat > soc/rtl/uart_rx.v << 'EOF'
module uart_rx (input clk, rst, rx, output reg [7:0] data, output reg valid);
  always @(posedge clk)
    if (rst) begin data <= 0; valid <= 0; end
    else begin data <= {rx, data[7:1]}; valid <= 1; end
endmodule
EOF
cat > soc/rtl/soc_top.v << 'EOF'
module soc_top (input clk, rst, rx, output tx);
  // instances of alu, fifo, fifo_ctrl, uart_tx and uart_rx go here
endmodule
EOF

# ---------------- Testbenches ----------------
for t in alu fifo uart top; do
  echo "module tb_$t; /* testbench for $t */ endmodule" > soc/tb/tb_$t.sv
done

# ---------------- Regression run1 (yesterday) ----------------
printf "UVM_INFO @ 0: alu_add_test started\nUVM_INFO @ 50: 50 ADD checks done\nTEST PASSED\n" > soc/regress/run1/alu_add_test.log
printf "UVM_INFO @ 0: alu_sub_test started\nUVM_ERROR @ 40: SUB mismatch exp=7 got=11\nUVM_ERROR @ 80: SUB mismatch exp=1 got=11\nTEST FAILED\n" > soc/regress/run1/alu_sub_test.log
printf "UVM_INFO @ 0: fifo_full_test started\nUVM_INFO @ 120: full flag ok\nTEST PASSED\n" > soc/regress/run1/fifo_full_test.log
printf "UVM_INFO @ 0: fifo_empty_test started\nUVM_INFO @ 60: empty flag ok\nTEST PASSED\n" > soc/regress/run1/fifo_empty_test.log
printf "UVM_INFO @ 0: uart_tx_test started\nUVM_ERROR @ 700: stop bit mismatch exp=1 got=0\nTEST FAILED\n" > soc/regress/run1/uart_tx_test.log
printf "UVM_INFO @ 0: uart_rx_test started\nUVM_INFO @ 900: 16 bytes received\nTEST PASSED\n" > soc/regress/run1/uart_rx_test.log

# ---------------- Regression run2 (today) ----------------
printf "UVM_INFO @ 0: alu_add_test started\nUVM_INFO @ 50: 50 ADD checks done\nTEST PASSED\n" > soc/regress/run2/alu_add_test.log
printf "UVM_INFO @ 0: alu_sub_test started\nUVM_ERROR @ 40: SUB mismatch exp=7 got=11\nUVM_ERROR @ 80: SUB mismatch exp=1 got=11\nTEST FAILED\n" > soc/regress/run2/alu_sub_test.log
printf "UVM_INFO @ 0: fifo_full_test started\nUVM_WARNING @ 55: X detected on rd_data\nUVM_ERROR @ 120: full flag mismatch exp=1 got=0\nTEST FAILED\n" > soc/regress/run2/fifo_full_test.log
printf "UVM_INFO @ 0: fifo_empty_test started\nUVM_WARNING @ 30: x detected on empty\nUVM_INFO @ 60: empty flag ok\nTEST PASSED\n" > soc/regress/run2/fifo_empty_test.log
printf "UVM_INFO @ 0: uart_tx_test started\nUVM_INFO @ 700: 16 bytes sent\nTEST PASSED\n" > soc/regress/run2/uart_tx_test.log
printf "UVM_INFO @ 0: uart_rx_test started\nUVM_ERROR @ 900: parity mismatch exp=0 got=1\nTEST FAILED\n" > soc/regress/run2/uart_rx_test.log
gzip soc/regress/run2/uart_rx_test.log      # the simulator compressed this one

# ---------------- ALU expected vs actual results ----------------
printf "op=ADD a=3 b=4 y=7\nop=SUB a=9 b=2 y=7\nop=SUB a=6 b=5 y=1\nop=AND a=5 b=3 y=1\nop=XOR a=5 b=3 y=6\n" > soc/golden/alu_expected.txt
printf "op=ADD a=3 b=4 y=7\nop=SUB a=9 b=2 y=11\nop=SUB a=6 b=5 y=11\nop=AND a=5 b=3 y=1\nop=XOR a=5 b=3 y=6\n" > soc/results/alu_actual.txt

# ---------------- Timing report: slack  block  path ----------------
cat > soc/reports/timing_soc.rpt << 'EOF'
0.42  alu   a_reg[0] -> y_reg[3]
-0.27 fifo  wr_ptr_reg[2] -> full_reg
1.05  uart  baud_cnt_reg[3] -> tx_reg
-0.11 alu   b_reg[2] -> y_reg[3]
-0.38 fifo  rd_ptr_reg[1] -> empty_reg
0.15  uart  shift_reg[7] -> rx_data_reg[7]
-0.04 uart  parity_reg -> rx_err_reg
0.88  alu   op_reg[1] -> y_reg[0]
-0.19 fifo  wr_ptr_reg[0] -> mem_reg[3][7]
0.31  fifo  rd_ptr_reg[0] -> rd_data_reg[2]
EOF

# ---------------- Waveforms ----------------
echo "\$timescale 1ns \$end" > soc/waves/soc_top.vcd
yes "b1010 data" | head -200000 >> soc/waves/soc_top.vcd      # about 2.1 MB
echo "\$timescale 1ns \$end" > soc/waves/alu.vcd
yes "b0011 y" | head -200 >> soc/waves/alu.vcd               # small

# ---------------- Regression summary script (not executable yet) ----------------
cat > soc/scripts/run_regress.sh << 'EOF'
#!/bin/bash
# Prints a short summary of today's regression (run2)
echo "== Regression summary : regress/run2 =="
grep -h "TEST" regress/run2/*.log | sort | uniq -c
echo "Failing tests:"
grep -l "TEST FAILED" regress/run2/*.log
EOF
chmod 644 soc/scripts/run_regress.sh

# ---------------- Junk left by old simulations ----------------
echo "temp data" > soc/tmp/sim1.tmp
echo "temp data" > soc/tmp/sim2.tmp
echo "core dump" > soc/tmp/core.1234

# ---------------- Pack everything into one archive ----------------
tar -czf soc_delivery.tar.gz soc
rm -r soc

echo "Input file created:"
ls -l soc_delivery.tar.gz
