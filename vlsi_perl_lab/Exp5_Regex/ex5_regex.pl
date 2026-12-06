#!/usr/bin/env perl
# Experiment 5 : Regular Expressions
# How to run :  cd Exp5_Regex
#               perl ex5_regex.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately

print "==== Experiment 5 : Regular Expressions ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Match, ignore case, anchors, word boundary ----------
print "\nStep 1: Match, ignore case, anchors, word boundary\n";
print "----------------------------------------\n";
{
    my $line = "UVM_ERROR @ 60: SUB mismatch exp=6 got=4";
    print "1. error line\n"        if $line =~ /UVM_ERROR/;
    print "2. found (any case)\n"  if $line =~ /uvm_error/i;
    print "3. starts with UVM\n"   if $line =~ /^UVM/;
    print "4. ends with got=4\n"   if $line =~ /got=4$/;
    print "5. whole word SUB\n"    if $line =~ /\bSUB\b/;
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Capture values with ( ) ----------
print "\nStep 2: Capture values with ( )\n";
print "----------------------------------------\n";
{
    my $line = "UVM_ERROR @ 60: SUB mismatch exp=6 got=4";
    if ($line =~ /exp=(\d+) got=(\d+)/) {
        print "Expected $1, got $2\n";
    }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: Operators: m//, !~, s///, s///g, qr//, $& ----------
print "\nStep 3: Operators: m//, !~, s///, s///g, qr//, \$&\n";
print "----------------------------------------\n";
{
    my $files = "rtl/alu.v rtl/adder.v";
    print "has a Verilog file\n" if $files =~ m/\.v/;
    print "no VHDL file\n"       if $files !~ /\.vhd/;
    my $one = $files;  $one =~ s/rtl/src/;      # replace the first
    my $all = $files;  $all =~ s/rtl/src/g;     # replace all (g = global)
    print "s///  : $one\n";
    print "s///g : $all\n";
    my $vfile = qr/\w+\.v\b/;                   # save a pattern
    while ($files =~ /$vfile/g) { print "found : $&\n" }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: Character classes ----------
print "\nStep 4: Character classes\n";
print "----------------------------------------\n";
{
    my $path = "a_reg[3] -> y_reg[0] slack -0.31";
    print "has a digit (\\d)\n"         if $path =~ /\d/;
    print "starts with word char (\\w)\n" if $path =~ /^\w/;
    print "has a space (\\s)\n"         if $path =~ /\s/;
    print "has a or y ([ay])\n"        if $path =~ /[ay]/;
    print "has a-z ([a-z])\n"          if $path =~ /[a-z]/;
    print "has non-digit (\\D)\n"       if $path =~ /\D/;
    print "not digit/space ([^\\d\\s])\n" if $path =~ /[^\d\s]/;
    while ($path =~ /(\d+)/g) { print "number: $1\n" }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: Quantifiers: + * ? {m} {m,} {m,n} ----------
print "\nStep 5: Quantifiers: + * ? {m} {m,} {m,n}\n";
print "----------------------------------------\n";
{
    print "bus range : $1:$2\n" if "data_bus[7:0]" =~ /\[(\d+):(\d+)\]/;
    print "slack     : $1\n"    if "slack   -0.31" =~ /slack\s*(-?\d+\.\d+)/;
    foreach my $s ("rst", "rst_n") { print "$s is a reset\n" if $s =~ /^rst(_n)?$/ }
    print "8-bit hex  : ok\n"   if "8'hFF" =~ /'h[0-9A-F]{2}$/;
    print "3+ digits  : $1\n"   if "Area 1500 um2" =~ /(\d{3,})/;
    print "PIN 2-4    : ok\n"   if "1234" =~ /^\d{2,4}$/;
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: Greedy vs lazy ----------
print "\nStep 6: Greedy vs lazy\n";
print "----------------------------------------\n";
{
    my $text = "<clk> and <rst_n>";
    print "greedy .*  : $1\n" if $text =~ /<(.*)>/;
    print "lazy   .*? : $1\n" if $text =~ /<(.*?)>/;
    while ($text =~ /<([^>]+)>/g) { print "tag: $1\n" }
}
print "Press Enter for the next step..."; <STDIN>;

print "\nExperiment 5 finished.\n";
