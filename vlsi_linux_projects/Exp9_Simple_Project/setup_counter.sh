#!/bin/bash
# Simple Project : 4-bit Up Counter
# This script creates the INPUT files for the project in a folder called delivery/
# (as if a teammate handed the files over to you).
#
# How to run :  cd Exp9_Simple_Project
#               bash setup_counter.sh
# Then answer the questions in Exp9_Simple_Project_Questions.pdf

mkdir delivery

# ---- New version of the design (has an enable input) ----
cat > delivery/counter.v << 'EOF'
module counter (
  input            clk,
  input            rst,
  input            en,
  output reg [3:0] count
);
  always @(posedge clk)
    if (rst)
      count <= 4'd0;
    else if (en)
      count <= count + 4'd1;
endmodule
EOF

# ---- Old version of the design (no enable) ----
cat > delivery/counter_old.v << 'EOF'
module counter (
  input            clk,
  input            rst,
  output reg [3:0] count
);
  always @(posedge clk)
    if (rst)
      count <= 4'd0;
    else
      count <= count + 4'd1;
endmodule
EOF

# ---- Testbench ----
cat > delivery/tb_counter.v << 'EOF'
module tb_counter;
  reg clk = 0, rst = 1, en = 0;
  wire [3:0] count;
  counter dut (.clk(clk), .rst(rst), .en(en), .count(count));
  always #5 clk = ~clk;
  initial begin
    #10 rst = 0; en = 1;
    #200 $finish;
  end
endmodule
EOF

# ---- Run script (a pretend simulator that prints the simulation log) ----
cat > delivery/run_sim.sh << 'EOF'
#!/bin/bash
# Pretend simulator: prints the log of one counter test
echo "UVM_INFO @ 0: Running test counter_test"
echo "UVM_INFO @ 10: Reset done count=0"
echo "UVM_INFO @ 20: en=1 count=1"
echo "UVM_INFO @ 30: en=1 count=2"
echo "UVM_WARNING @ 40: en is X for 1 cycle"
echo "UVM_INFO @ 50: en=0 count=2 (hold)"
echo "UVM_ERROR @ 60: hold mismatch exp=2 got=3"
echo "UVM_INFO @ 70: en=1 count=3"
echo "UVM_INFO @ 160: en=1 count=15"
echo "UVM_ERROR @ 170: wrap mismatch exp=0 got=15"
echo "UVM_INFO @ 180: Test finished"
echo "Errors: 2  Warnings: 1"
echo "TEST FAILED"
EOF
chmod 644 delivery/run_sim.sh      # NOT executable yet (you will fix this)

# ---- Timing report: first column = slack in ns ----
cat > delivery/timing.rpt << 'EOF'
0.62  count_reg[0] -> count_reg[1]
-0.18 count_reg[1] -> count_reg[3]
0.35  en_reg -> count_reg[0]
-0.07 count_reg[2] -> count_reg[3]
1.10  rst_reg -> count_reg[2]
-0.24 count_reg[0] -> count_reg[3]
0.05  en_reg -> count_reg[3]
EOF

# ---- A big waveform dump (about 1.4 MB) ----
echo "\$timescale 1ns \$end" > delivery/counter.vcd
yes "b0101 count" | head -120000 >> delivery/counter.vcd

echo "Input files created in delivery/ :"
ls -l delivery
