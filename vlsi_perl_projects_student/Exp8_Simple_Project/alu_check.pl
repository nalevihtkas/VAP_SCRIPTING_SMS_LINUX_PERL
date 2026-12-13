#!/usr/bin/env perl
# Simple Project : ALU Test Checker  -  STARTER (fill in every step)
# Reads the ALU RTL and its simulation log, finds the errors and writes a report.
# How to run :  cd Exp8_Simple_Project
#               perl setup_alu.pl      (creates the input files)
#               perl alu_check.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately
use lib '.';              # look for .pm files in this folder
use AluReport;            # gets status_line() automatically (@EXPORT)

# ---------- Data shared by all the steps ----------
our $project = "ALU_check";                    # our = global
my $design   = "alu";
my $width    = 4;
my %file     = (rtl => "rtl/$design.v", log => "sim/" . $design . "_sim.log");
my (@inputs, @outputs, %port_width);           # filled in Step 3
my %count    = (INFO => 0, WARNING => 0, ERROR => 0);
my (@errors, $coverage);                       # filled in Step 4
my (@mismatch, @bad_ops);                      # filled in Step 5
my $result;                                    # filled in Step 7

print "==== Simple Project : ALU Test Checker ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Project settings ----------
print "\nStep 1: Project settings\n";
print "----------------------------------------\n";
{
    # TASK (Exp1, Exp2):
    #   Print the project settings: the design name in capitals and its length, the biggest
    #   value on a 4-bit bus, the list of 5 operations with its count, first and last element, a
    #   variable with no value (undef), both file names (use \t), the position where the log
    #   file name starts, and a single-quoted string.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Check the input files ----------
print "\nStep 2: Check the input files\n";
print "----------------------------------------\n";
{
    # TASK (Exp3, Exp4, Exp6):
    #   For every file in %file: stop with die if it does not exist; otherwise print its size
    #   and whether it is readable and writable. Then try to open sim/old_run.log and print the
    #   reason it fails.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: Read the ports from the RTL ----------
print "\nStep 3: Read the ports from the RTL\n";
print "----------------------------------------\n";
{
    # TASK (Exp4, Exp5, Exp6):
    #   Read rtl/alu.v line by line. Print the module name. For every input/output line, find
    #   the direction, the name and the width ([3:0] = 4 bits, no range = 1 bit). Store names in
    #   @inputs / @outputs and widths in %port_width. Print the inputs with their widths, the
    #   outputs, and the total number of input bits.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: Read the simulation log ----------
print "\nStep 4: Read the simulation log\n";
print "----------------------------------------\n";
{
    # TASK (Exp3, Exp5, Exp6):
    #   Read sim/alu_sim.log. Count the lines and the UVM_INFO, UVM_WARNING and UVM_ERROR lines
    #   in %count, keep every error line in @errors, and capture the coverage number. Print all
    #   counts and the coverage.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: Look inside each error ----------
print "\nStep 5: Look inside each error\n";
print "----------------------------------------\n";
{
    # TASK (Exp4, Exp5):
    #   For each error line: split it into words and put every name=value word into a hash (use
    #   a qr// pattern). Capture the time and the component name in [ ]. Print time, component,
    #   operation, inputs, expected and got. Save each mismatch in an array of hashes and the
    #   operation names in @bad_ops.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: Find the wrong bits ----------
print "\nStep 6: Find the wrong bits\n";
print "----------------------------------------\n";
{
    # TASK (Exp2, Exp3):
    #   For each mismatch, compare expected and got bit by bit from bit 3 down to bit 0 and
    #   print X for a wrong bit and . for a correct bit.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 7: Decide the result ----------
print "\nStep 7: Decide the result\n";
print "----------------------------------------\n";
{
    # TASK (Exp2, Exp3):
    #   Decide the result: PASS (no errors, no warnings), PASS (with warnings) or FAIL. Print
    #   'Needs debug' if there are errors or more than 2 warnings. Grade the coverage (>= 95
    #   Excellent, >= 80 Good, else Poor) and warn if it is below 90 using unless. With
    #   given/when, print the op code to check for each failing operation.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 8: Write the report ----------
print "\nStep 8: Write the report\n";
print "----------------------------------------\n";
{
    # TASK (Exp6, Exp7):
    #   If alu_report.txt exists, rename it to alu_report_old.txt. Write a new alu_report.txt
    #   with banner() (call it by its full name) and status_line() for design, errors, warnings,
    #   coverage and result. Append the failing operations with >>. Read the whole file back,
    #   print its line count and its contents. Delete sim/alu_sim.tmp.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

print "\nSimple Project finished.\n";
