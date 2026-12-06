#!/usr/bin/env perl
# Experiment 6 : File Handling
# How to run :  cd Exp6_File_Handling
#               perl ex6_file_handling.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately

print "==== Experiment 6 : File Handling ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Write a file (>) ----------
print "\nStep 1: Write a file (>)\n";
print "----------------------------------------\n";
{
    open(my $fh, '>', "sim.log") or die "Cannot open sim.log: $!";
    print $fh "UVM_INFO @ 0: test started\n";
    print $fh "UVM_ERROR @ 60: SUB mismatch\n";
    print $fh "UVM_INFO @ 90: test finished\n";
    close($fh);
    print "sim.log written\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Read line by line (<) ----------
print "\nStep 2: Read line by line (<)\n";
print "----------------------------------------\n";
{
    open(my $fh, '<', "sim.log") or die "Cannot open sim.log: $!";
    while (my $line = <$fh>) {
        chomp($line);
        print "line $.: $line\n";
    }
    close($fh);
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: Append (>>) and read the whole file ----------
print "\nStep 3: Append (>>) and read the whole file\n";
print "----------------------------------------\n";
{
    open(my $fh, '>>', "sim.log") or die "Cannot open sim.log: $!";
    print $fh "TEST FAILED\n";
    close($fh);
    open($fh, '<', "sim.log") or die "Cannot open sim.log: $!";
    my @lines = <$fh>;
    close($fh);
    print "sim.log now has ", scalar(@lines), " lines:\n";
    print @lines;
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: Mini task: count errors into a report ----------
print "\nStep 4: Mini task: count errors into a report\n";
print "----------------------------------------\n";
{
    open(my $in,  '<', "sim.log")    or die "Cannot open sim.log: $!";
    open(my $out, '>', "report.txt") or die "Cannot open report.txt: $!";
    my $errors = 0;
    while (my $line = <$in>) {
        $errors++ if $line =~ /UVM_ERROR/;
    }
    print $out "Errors: $errors\n";
    close($in);  close($out);
    print "report.txt: Errors: $errors\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: File tests, rename, unlink ----------
print "\nStep 5: File tests, rename, unlink\n";
print "----------------------------------------\n";
{
    print "sim.log exists\n"       if -e "sim.log";
    print "size: ", -s "sim.log", " bytes\n";
    print "readable\n"             if -r "sim.log";
    print "writable\n"             if -w "sim.log";
    print "not executable\n"       unless -x "sim.log";
    rename("sim.log", "sim_run1.log") or warn "Rename failed: $!";
    print "renamed to sim_run1.log\n" if -e "sim_run1.log";
    open(my $t, '>', "temp.txt") or die $!;  close($t);
    unlink("temp.txt") or warn "Delete failed: $!";
    print "temp.txt deleted\n" unless -e "temp.txt";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: What happens when a file is missing ----------
print "\nStep 6: What happens when a file is missing\n";
print "----------------------------------------\n";
{
    if (open(my $fh, '<', "missing.log")) {
        print "opened\n";
    } else {
        print "Cannot open missing.log: $!\n";
    }
}
print "Press Enter for the next step..."; <STDIN>;

print "\nExperiment 6 finished.\n";
