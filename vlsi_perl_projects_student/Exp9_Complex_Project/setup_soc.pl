#!/usr/bin/env perl
# Complex Project : Mini SoC Sign-off Tool - creates the INPUT files
# How to run :  cd Exp9_Complex_Project
#               perl setup_soc.pl
# Run it again any time to get fresh input files.

use strict;
use warnings;

foreach my $d ("rtl", "tech", "netlist", "regress", "regress/run2", "reports") {
    mkdir $d unless -d $d;
}

# write_file(name, text) : create one file
sub write_file {
    my ($name, $text) = @_;
    open(my $fh, '>', $name) or die "Cannot write $name: $!";
    print $fh $text;
    close($fh);
    print "created $name\n";
}

# ---------------- settings ----------------
write_file("config.txt", <<'EOF');
# Mini SoC sign-off settings
project      = mini_soc
clock_ns     = 10
min_coverage = 90
max_errors   = 0
run          = run2

tests        = alu_add_test alu_sub_test fifo_full_test fifo_empty_test uart_tx_test uart_rx_test
EOF

# ---------------- RTL file list (spi_master.v is NOT delivered) ----------------
write_file("filelist.f", join("\n", "rtl/alu.v", "rtl/fifo.v", "rtl/fifo_ctrl.sv", "rtl/uart_tx.v",
                              "rtl/uart_rx.v", "rtl/spi_master.v", "rtl/soc_top.v") . "\n");
write_file("rtl/alu.v",       "module alu (input [3:0] a, b, input [2:0] op, output [3:0] y);\nendmodule\n");
write_file("rtl/fifo.v",      "module fifo (input clk, rst, wr, rd, input [7:0] din,\n             output [7:0] dout, output full, empty);\nendmodule\n");
write_file("rtl/fifo_ctrl.sv","module fifo_ctrl (input logic clk, full, empty, output logic wr, rd);\nendmodule\n");
write_file("rtl/uart_tx.v",   "module uart_tx (input clk, start, input [7:0] data, output tx);\nendmodule\n");
write_file("rtl/uart_rx.v",   "module uart_rx (input clk, rx, output [7:0] data, output valid);\nendmodule\n");
write_file("rtl/soc_top.v",   "module soc_top (input clk, rst, rx, output tx);\n  // alu, fifo, fifo_ctrl, uart_tx, uart_rx\nendmodule\n");

# ---------------- standard cell library ----------------
write_file("tech/cells.txt", <<'EOF');
# name        area (um2)  delay (ns)
cell NAND2    area=1.20   delay=0.05
cell NOR2     area=1.40   delay=0.06
cell INV      area=0.60   delay=0.02
cell DFF      area=4.50   delay=0.12
cell MUX2     area=2.80   delay=0.09
cell XOR2     area=2.20   delay=0.08
EOF

# ---------------- gate-level netlist ----------------
my $net = "module soc_top_syn (clk, rst, rx, tx);\n  input clk, rst, rx;\n  output tx;\n";
my $u = 1;
foreach my $pair (["NAND2", 6], ["NOR2", 3], ["INV", 5], ["DFF", 8], ["MUX2", 2], ["XOR2", 4], ["FILL1", 3]) {
    my ($cell, $n) = @$pair;
    for (my $i = 0; $i < $n; $i++) {
        $net .= "  $cell U$u (.A(n$u), .Y(n" . ($u + 1) . "));\n";
        $u++;
    }
}
$net .= "endmodule\n";
write_file("netlist/soc_top_syn.v", $net);

# ---------------- regression run2 (today) ----------------
write_file("regress/run2/alu_add_test.log", <<'EOF');
UVM_INFO @ 0: [TEST] alu_add_test started
UVM_INFO @ 50: [ALU_SCB] 50 ADD checks done
UVM_INFO @ 60: [COV] coverage=96
TEST PASSED
EOF
write_file("regress/run2/alu_sub_test.log", <<'EOF');
UVM_INFO @ 0: [TEST] alu_sub_test started
UVM_ERROR @ 40: [ALU_SCB] SUB mismatch exp=7 got=11
UVM_ERROR @ 80: [ALU_SCB] SUB mismatch exp=1 got=11
UVM_INFO @ 90: [COV] coverage=88
TEST FAILED
EOF
write_file("regress/run2/fifo_full_test.log", <<'EOF');
UVM_INFO @ 0: [TEST] fifo_full_test started
UVM_WARNING @ 55: [FIFO_MON] X detected on rd_data
UVM_ERROR @ 120: [FIFO_SCB] [CHK] full flag mismatch exp=1 got=0
UVM_INFO @ 130: [COV] coverage=81
TEST FAILED
EOF
write_file("regress/run2/fifo_empty_test.log", <<'EOF');
UVM_INFO @ 0: [TEST] fifo_empty_test started
UVM_WARNING @ 30: [FIFO_MON] x detected on empty
UVM_INFO @ 60: [COV] coverage=93
TEST PASSED
EOF
write_file("regress/run2/uart_tx_test.log", <<'EOF');
UVM_INFO @ 0: [TEST] uart_tx_test started
UVM_INFO @ 700: [UART_SCB] sent 16 bytes
UVM_INFO @ 710: [COV] coverage=97
TEST PASSED
EOF
# uart_rx_test was run again: only the rerun log exists
write_file("regress/run2/uart_rx_test_rerun.log", <<'EOF');
UVM_INFO @ 0: [TEST] uart_rx_test started (rerun)
UVM_ERROR @ 900: [UART_SCB] data mismatch exp=8'hA5 got=8'h25
UVM_INFO @ 950: [COV] coverage=85
TEST FAILED
EOF
unlink("regress/run2/uart_rx_test.log");
write_file("regress/run2/sim_scratch.tmp", "scratch data\n");          # junk: will be deleted

# ---------------- yesterday's summary (run1) ----------------
write_file("regress/run1_summary.txt", <<'EOF');
alu_add_test PASS
alu_sub_test FAIL
fifo_full_test PASS
fifo_empty_test PASS
uart_tx_test FAIL
uart_rx_test PASS
EOF

# ---------------- timing report: slack  block  path ----------------
write_file("reports/timing_soc.rpt", <<'EOF');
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

write_file("signoff_report.txt", "old sign-off report from last week\n");   # will be renamed
print "Input files ready. Now run: perl soc_signoff.pl\n";
