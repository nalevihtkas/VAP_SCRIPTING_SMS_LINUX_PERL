#!/usr/bin/env perl
# Experiment 3 : Decisions and Loops
# How to run :  cd Exp3_Decisions_Loops
#               perl ex3_decisions_loops.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately

print "==== Experiment 3 : Decisions and Loops ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: if, if-else, nested if ----------
print "\nStep 1: if, if-else, nested if\n";
print "----------------------------------------\n";
{
    my $errors = 2;
    if ($errors > 0) { print "Test FAILED\n" }

    my $width = 7;
    if ($width % 2 == 0) { print "$width is even\n" } else { print "$width is odd\n" }

    my $slack = 0.05;
    if ($slack >= 0) {
        print "Timing MET\n";
        if ($slack < 0.1) { print "  but margin is small\n" }
    }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: if - elsif - else ladder ----------
print "\nStep 2: if - elsif - else ladder\n";
print "----------------------------------------\n";
{
    my $coverage = 85;
    if    ($coverage >= 95) { print "Coverage: Excellent\n" }
    elsif ($coverage >= 80) { print "Coverage: Good\n" }
    elsif ($coverage >= 60) { print "Coverage: Average\n" }
    else                    { print "Coverage: Poor\n" }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: unless, unless-else, unless-elsif ----------
print "\nStep 3: unless, unless-else, unless-elsif\n";
print "----------------------------------------\n";
{
    my $errors = 0;
    unless ($errors) { print "No errors\n" }

    unless ($errors > 0) { print "Result: PASS\n" } else { print "Result: FAIL\n" }

    my $freq = 50;
    unless ($freq >= 100) { print "Clock below 100 MHz\n" }
    elsif  ($freq >= 500) { print "Very fast clock\n" }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: for and foreach ----------
print "\nStep 4: for and foreach\n";
print "----------------------------------------\n";
{
    for (my $bit = 0; $bit < 4; $bit++) { print "bit[$bit] " }
    print "\n";

    my @tests = ("add_test", "sub_test", "and_test");
    foreach my $t (@tests) { print "Running $t\n" }
    print "Done: $_\n" for @tests;
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: while, do-while, until ----------
print "\nStep 5: while, do-while, until\n";
print "----------------------------------------\n";
{
    my $cycle = 1;
    while ($cycle <= 3) { print "while  : clock cycle $cycle\n"; $cycle++ }

    my $try = 5;
    do { print "do-while: runs once even if the condition is false\n"; $try++ } while ($try < 3);

    my $count = 0;
    until ($count == 3) { print "until  : count = $count\n"; $count++ }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: Nested loops ----------
print "\nStep 6: Nested loops\n";
print "----------------------------------------\n";
{
    foreach my $row (0..1) {
        foreach my $col (0..2) { print "mem[$row][$col] " }
        print "\n";
    }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 7: given-when (switch) and goto ----------
print "\nStep 7: given-when (switch) and goto\n";
print "----------------------------------------\n";
{
    use feature 'switch';
    no warnings;                 # given/when is old; this hides its warnings
    my $op = "SUB";
    given ($op) {
        when ("ADD") { print "Opcode 00\n" }
        when ("SUB") { print "Opcode 01\n" }
        default      { print "Unknown\n" }
    }

    my $i = 1;
    AGAIN: print "goto value: $i\n";
    $i++;
    goto AGAIN if $i <= 3;
}
print "Press Enter for the next step..."; <STDIN>;

print "\nExperiment 3 finished.\n";
