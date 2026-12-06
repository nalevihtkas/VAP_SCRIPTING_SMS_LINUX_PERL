#!/usr/bin/env perl
# Experiment 7 : Modules and Packages
# How to run :  cd Exp7_Modules_Packages
#               perl ex7_modules_packages.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately
use lib '.';                             # look for .pm files in this folder
use MathTools;                           # gets add() and subt() (@EXPORT)
use Report qw(pass_msg fail_msg);        # gets only what we ask (@EXPORT_OK)

print "==== Experiment 7 : Modules and Packages ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Call a module subroutine by its full name ----------
print "\nStep 1: Call a module subroutine by its full name\n";
print "----------------------------------------\n";
{
    my $sum = MathTools::add(10, 5);
    print "MathTools::add(10, 5) = $sum\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Exported subroutines (@EXPORT) ----------
print "\nStep 2: Exported subroutines (\@EXPORT)\n";
print "----------------------------------------\n";
{
    print "add(8, 8)  = ", add(8, 8), "\n";
    print "subt(8, 3) = ", subt(8, 3), "\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: Import on request (@EXPORT_OK) ----------
print "\nStep 3: Import on request (\@EXPORT_OK)\n";
print "----------------------------------------\n";
{
    print pass_msg("add_test"), "\n";
    print fail_msg("sub_test"), "\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: Several packages in one file ----------
print "\nStep 4: Several packages in one file\n";
print "----------------------------------------\n";
{
    {
        package Adder;
        sub info { return "4-bit adder" }
    }
    {
        package Mux;
        sub info { return "2:1 mux" }
    }
    print "Adder: ", Adder::info(), "\n";
    print "Mux  : ", Mux::info(), "\n";
    print "Current package: ", __PACKAGE__, "\n";
}
print "Press Enter for the next step..."; <STDIN>;

print "\nExperiment 7 finished.\n";
