#!/usr/bin/env perl
# Experiment 1 : Variables, Data Types and Scope
# How to run :  cd Exp1_Variables
#               perl ex1_variables.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately

print "==== Experiment 1 : Variables, Data Types and Scope ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Scalars: one value ($) ----------
print "\nStep 1: Scalars: one value (\$)\n";
print "----------------------------------------\n";
{
    my $width  = 8;          # number
    my $delay  = 2.5;        # decimal number
    my $module = "alu";      # string
    my $clk;                 # no value yet = undef
    print "Module: $module, width: $width, delay: $delay ns\n";
    print "clk is ", (defined $clk ? $clk : "undef"), "\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Arrays: a list (@) ----------
print "\nStep 2: Arrays: a list (\@)\n";
print "----------------------------------------\n";
{
    my @signals = ("clk", "rst_n", "data_in");
    print "All signals : @signals\n";
    print "First signal: $signals[0]\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: Hashes: name => value (%) ----------
print "\nStep 3: Hashes: name => value (%)\n";
print "----------------------------------------\n";
{
    my %port = (name => "data_in", dir => "input", width => 8);
    print "Port $port{name} is an $port{dir} of $port{width} bits\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: True and false ----------
print "\nStep 4: True and false\n";
print "----------------------------------------\n";
{
    my $zero = 0;   my $empty = "";   my $nothing;
    my $ten  = 10;  my $result = "PASS";
    if ($zero)    { print "0 is TRUE\n" }      else { print "0 is FALSE\n" }
    if ($empty)   { print "'' is TRUE\n" }     else { print "'' is FALSE\n" }
    if ($nothing) { print "undef is TRUE\n" }  else { print "undef is FALSE\n" }
    if ($ten)     { print "10 is TRUE\n" }     else { print "10 is FALSE\n" }
    if ($result)  { print "PASS is TRUE\n" }   else { print "PASS is FALSE\n" }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: Single quotes, double quotes, escapes ----------
print "\nStep 5: Single quotes, double quotes, escapes\n";
print "----------------------------------------\n";
{
    my $sig = "clk";
    print 'Single: $sig\n', "\n";
    print "Double: $sig\n";
    print "Tab:\t$sig\nQuote: \"$sig\"\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: Scope: my, our and { } blocks ----------
print "\nStep 6: Scope: my, our and { } blocks\n";
print "----------------------------------------\n";
{
    our $project = "ALU_v1";     # our = global, visible everywhere
    my  $top     = "alu_top";    # my  = visible in this block only
    {
        my $inner = "inside";
        print "In block: $inner, $top, $project\n";
    }
    # print $inner;   # ERROR if you remove the #: $inner does not exist here
    print "Outside : $top, $project\n";
}
print "Press Enter for the next step..."; <STDIN>;

print "\nExperiment 1 finished.\n";
