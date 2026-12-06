#!/usr/bin/env perl
# Experiment 2 : Operators and Strings
# How to run :  cd Exp2_Operators_Strings
#               perl ex2_operators_strings.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately

print "==== Experiment 2 : Operators and Strings ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Arithmetic ----------
print "\nStep 1: Arithmetic\n";
print "----------------------------------------\n";
{
    my $x = 10;  my $y = 3;
    print "x + y  = ", $x + $y,  "\n";
    print "x - y  = ", $x - $y,  "\n";
    print "x * y  = ", $x * $y,  "\n";
    print "x / y  = ", $x / $y,  "\n";
    print "x % y  = ", $x % $y,  "   (remainder)\n";
    print "2 ** 8 = ", 2 ** 8,   "  (power: values of an 8-bit bus)\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Assignment operators ----------
print "\nStep 2: Assignment operators\n";
print "----------------------------------------\n";
{
    my $cycles = 10;
    $cycles += 5;   print "after += 5 : $cycles\n";    # cycles = cycles + 5
    $cycles *= 2;   print "after *= 2 : $cycles\n";    # cycles = cycles * 2
    $cycles %= 4;   print "after %= 4 : $cycles\n";    # cycles = cycles % 4
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: Comparing numbers ----------
print "\nStep 3: Comparing numbers\n";
print "----------------------------------------\n";
{
    my $slack = -0.12;
    print "slack < 0 ? ", ($slack < 0 ? "VIOLATED" : "MET"), "\n";
    print "8 == 8   gives '", (8 == 8), "'\n";
    print "8 == 16  gives '", (8 == 16), "'\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: Comparing strings ----------
print "\nStep 4: Comparing strings\n";
print "----------------------------------------\n";
{
    my $t1 = "add_test";  my $t2 = "sub_test";
    print "t1 eq t2 ? ", ($t1 eq $t2 ? "YES" : "NO"), "\n";
    print "t1 ne t2 ? ", ($t1 ne $t2 ? "YES" : "NO"), "\n";
    print "t1 lt t2 ? ", ($t1 lt $t2 ? "YES" : "NO"), "  (alphabetical order)\n";
    print "10 == 10.0 ? ", (10 == "10.0" ? "YES" : "NO"), "\n";
    print "10 eq 10.0 ? ", ("10" eq "10.0" ? "YES" : "NO"), "\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: Logical operators: && || ! ----------
print "\nStep 5: Logical operators: && || !\n";
print "----------------------------------------\n";
{
    my $errors = 0;  my $warnings = 2;
    if ($errors == 0 && $warnings == 0) { print "Clean PASS\n" }
    if ($errors == 0 && $warnings > 0)  { print "PASS with warnings\n" }
    if ($errors > 0 || $warnings > 5)   { print "Needs debug\n" }
    if (!$errors)                       { print "No errors\n" }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: Joining strings: . and .= ----------
print "\nStep 6: Joining strings: . and .=\n";
print "----------------------------------------\n";
{
    my $path = "rtl" . "/" . "alu" . ".v";
    print "File: $path\n";
    my $msg = "TEST";
    $msg .= " PASSED";
    print "Message: $msg\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 7: String functions ----------
print "\nStep 7: String functions\n";
print "----------------------------------------\n";
{
    my $sig = "Data_Bus_Out";
    print "length : ", length($sig), "\n";
    print "lc     : ", lc($sig), "\n";
    print "uc     : ", uc($sig), "\n";
    print "index  of 'Bus': ", index($sig, "Bus"), "\n";
    print "rindex of '_'  : ", rindex($sig, "_"), "\n";
}
print "Press Enter for the next step..."; <STDIN>;

print "\nExperiment 2 finished.\n";
