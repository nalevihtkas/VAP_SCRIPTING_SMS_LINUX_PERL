#!/usr/bin/env perl
# Simple Project : ALU Test Checker - creates the INPUT files
# How to run :  cd Exp8_Simple_Project
#               perl setup_alu.pl
# Run it again any time to get fresh input files.

use strict;
use warnings;

mkdir "rtl" unless -d "rtl";
mkdir "sim" unless -d "sim";

# write_file(name, text) : create one file
sub write_file {
    my ($name, $text) = @_;
    open(my $fh, '>', $name) or die "Cannot write $name: $!";
    print $fh $text;
    close($fh);
    print "created $name\n";
}

write_file("rtl/alu.v", <<'EOF');
module alu (
  input        clk,
  input        rst_n,
  input  [3:0] a,
  input  [3:0] b,
  input  [2:0] op,
  output [3:0] y,
  output       carry
);
  // op: 000 ADD, 001 SUB, 010 AND, 011 OR, 100 XOR
endmodule
EOF

write_file("sim/alu_sim.log", <<'EOF');
UVM_INFO @ 0: [TEST] Running test alu_test
UVM_INFO @ 10: [DRV] Reset done
UVM_INFO @ 20: [SCB] op=ADD a=3 b=4 y=7
UVM_INFO @ 30: [SCB] op=SUB a=9 b=2 y=7
UVM_WARNING @ 40: [MON] X detected on carry
UVM_INFO @ 50: [SCB] op=AND a=5 b=3 y=1
UVM_ERROR @ 60: [SCB] op=SUB a=6 b=2 exp=4 got=8
UVM_INFO @ 70: [SCB] op=OR a=5 b=2 y=7
UVM_ERROR @ 80: [SCB] op=XOR a=5 b=3 exp=6 got=7
UVM_INFO @ 90: [TEST] Test finished
UVM_INFO @ 95: [COV] coverage=85
EOF

write_file("alu_report.txt", "old report from the last run\n");     # will be renamed
write_file("sim/alu_sim.tmp", "scratch data\n");                     # junk: will be deleted
print "Input files ready. Now run: perl alu_check.pl\n";
