#!/usr/bin/env perl
# Complex Project : Mini SoC Sign-off Tool  -  STARTER (fill in every step)
# Reads the settings, file list, cell library, netlist, regression logs and timing
# report of a mini SoC (ALU + FIFO + UART) and writes a sign-off report.
# How to run :  cd Exp9_Complex_Project
#               perl setup_soc.pl      (creates the input files)
#               perl soc_signoff.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately
use lib '.';                                   # look for .pm files in this folder
use LogTools;                                  # gets parse_log() automatically (@EXPORT)
use Timing qw(read_timing worst_path);         # gets only what we ask (@EXPORT_OK)

# ---------- Data shared by all the steps ----------
our $tool = "soc_signoff.pl";                  # our = global
my (%cfg, @tests);                             # Step 1
my @missing;                                   # Step 2
my $total_area = 0;                            # Step 3
my (@results, %errors_by_block);               # Step 4
my %today;                                     # Step 6
my ($worst, $tns);                             # Step 7
my $avg_cov;                                   # Step 8
my (@reasons, $status);                        # Step 9

print "==== Complex Project : Mini SoC Sign-off Tool ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Read the settings ----------
print "\nStep 1: Read the settings\n";
print "----------------------------------------\n";
{
    # TASK (Exp1, Exp2, Exp3, Exp4, Exp5, Exp6):
    #   Read config.txt into the hash %cfg. Skip comment lines (#) and empty lines. Each line is
    #   name = value; remove the spaces around the value. Print every setting except tests
    #   (sorted), split tests into @tests, print the count and the first two (slice), the
    #   project in capitals and the clock in MHz.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Check the RTL file list ----------
print "\nStep 2: Check the RTL file list\n";
print "----------------------------------------\n";
{
    # TASK (Exp1, Exp2, Exp4, Exp6):
    #   Read the whole filelist.f into an array. For each file: if it exists and is readable,
    #   add its size and print ok (mark .sv files using index); otherwise push it into @missing.
    #   Print the totals. If anything is missing, try to open the first missing file and print
    #   $!.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: Count the cells and the area ----------
print "\nStep 3: Count the cells and the area\n";
print "----------------------------------------\n";
{
    # TASK (Exp2, Exp4, Exp5, Exp6):
    #   Read tech/cells.txt into a hash of hashes $lib{cell}{area / delay}. Count every cell
    #   instance in the netlist into %used. FILL1 is not in the library: report and delete it.
    #   For each cell print count and area, and the total cells and total area (rounded to 2
    #   decimals). Find the slowest cell.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: Read the regression logs ----------
print "\nStep 4: Read the regression logs\n";
print "----------------------------------------\n";
{
    # TASK (Exp3, Exp4, Exp7):
    #   For every test, find its log in regress/run2: try test.log first and, if it does not
    #   exist, test_rerun.log (use a label and goto). Call parse_log() from LogTools. Save each
    #   result as a hash in @results and the error lines in a hash of arrays %errors_by_block
    #   (block = first word of the test name). Print one line per test.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: Look inside the errors ----------
print "\nStep 5: Look inside the errors\n";
print "----------------------------------------\n";
{
    # TASK (Exp4, Exp5):
    #   For each error line: capture time and the first [component] (lazy). Print expected and
    #   got: hex values (8'hXX, use a qr// pattern with {2}) or decimal values with the
    #   difference. Show what greedy .* would give. Turn each message into a signature (remove
    #   the prefix, replace every number by N) and count the different kinds. Count errors
    #   without the whole word mismatch. Print the first and last error (shift, pop) and the
    #   first hex value ($&).
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: Compare with yesterday ----------
print "\nStep 6: Compare with yesterday\n";
print "----------------------------------------\n";
{
    # TASK (Exp2, Exp3, Exp4, Exp6):
    #   Read regress/run1_summary.txt into %yesterday and fill %today from @results. Find new
    #   failures, fixed tests and tests still failing (print them with join). Count passes today
    #   with each and yesterday with values. Print the status of every block with a nested loop.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 7: Check the timing ----------
print "\nStep 7: Check the timing\n";
print "----------------------------------------\n";
{
    # TASK (Exp2, Exp4, Exp7):
    #   Use read_timing() and worst_path() from Timing (asked for with @EXPORT_OK). Count
    #   violating paths per block and the total negative slack (TNS). Print WNS with its path,
    #   TNS, violations per block, and the maximum frequency: period = clock - WNS, fmax = 1000
    #   / period (1 decimal).
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 8: Coverage and owners ----------
print "\nStep 8: Coverage and owners\n";
print "----------------------------------------\n";
{
    # TASK (Exp2, Exp3):
    #   Average the coverage with a do-while loop. With a for loop, number and grade each test
    #   (>= 95 Excellent, >= 90 Good, >= 80 Average, else Poor). Find the first failing test
    #   with until. With given/when, print which team gets each block's errors.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 9: Sign-off decision ----------
print "\nStep 9: Sign-off decision\n";
print "----------------------------------------\n";
{
    # TASK (Exp1, Exp2, Exp4, Exp7):
    #   Inside the step, write package Rules with errors_ok, timing_ok and coverage_ok. Add up
    #   all errors. Push a reason into @reasons for every rule that fails, and unshift the
    #   missing-file reason to the front. Status is READY only if there are no reasons. Print
    #   __PACKAGE__, the coverage rule, the status and the reasons.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 10: Write the sign-off report ----------
print "\nStep 10: Write the sign-off report\n";
print "----------------------------------------\n";
{
    # TASK (Exp1, Exp2, Exp6):
    #   Rename the old signoff_report.txt to signoff_report_prev.txt. Write the new report
    #   (project, status, all failed tests built with .=, area, WNS/TNS, coverage), then append
    #   the reasons and the tool name with >>. Read it back: print line count, size and
    #   contents. Delete regress/run2/sim_scratch.tmp.
    #
    # Write your code here (then delete the next line)
    print "(step not written yet)\n";
}
print "Press Enter for the next step..."; <STDIN>;

print "\nComplex Project finished.\n";
