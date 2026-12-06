#!/usr/bin/env perl
# Experiment 4 : Arrays, Lists and Hashes
# How to run :  cd Exp4_Arrays_Hashes
#               perl ex4_arrays_hashes.pl
# After every step, read the output, then press Enter for the next step.

use strict;               # all variables must be declared with my / our
use warnings;             # show warnings for mistakes
$| = 1;                   # print output immediately

print "==== Experiment 4 : Arrays, Lists and Hashes ====\n";
print "Press Enter to start..."; <STDIN>;

# ---------- Step 1: Array: access, length, last element ----------
print "\nStep 1: Array: access, length, last element\n";
print "----------------------------------------\n";
{
    my @regs = ("r0", "r1", "r2", "r3");
    print "First: $regs[0]   Last: $regs[-1]\n";
    print "Count: ", scalar(@regs), "\n";
    print "All  : @regs\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 2: Array slices ----------
print "\nStep 2: Array slices\n";
print "----------------------------------------\n";
{
    my @bus = (10, 20, 30, 40, 50);
    my @pick  = @bus[1, 3];      # elements 1 and 3
    my @range = @bus[0..2];      # elements 0 to 2
    print "Slice [1,3] : @pick\n";
    print "Range [0..2]: @range\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 3: push, pop, shift, unshift ----------
print "\nStep 3: push, pop, shift, unshift\n";
print "----------------------------------------\n";
{
    my @queue = ("txn1", "txn2");
    push    @queue, "txn3";      # add at the end
    unshift @queue, "txn0";      # add at the start
    print "Queue      : @queue\n";
    my $last  = pop   @queue;    # remove from the end
    my $first = shift @queue;    # remove from the start
    print "Removed    : $first and $last\n";
    print "Queue now  : @queue\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 4: Lists, split, join and scalar ----------
print "\nStep 4: Lists, split, join and scalar\n";
print "----------------------------------------\n";
{
    my ($period, $duty) = (10, 50);           # list into two scalars
    print "Clock: $period ns, $duty% duty\n";
    my @words = split(' ', "module alu input clk");
    print "split : @words\n";
    print "join  : ", join(" | ", @words), "\n";
    sub get_list { return (1, 2, 3, 4) }
    my @all = get_list();
    print "list context  : @all\n";
    print "scalar context: ", scalar(get_list()), "\n";
    print "array size    : ", scalar(@words), "\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 5: Hash: add, update, exists, delete, keys, values ----------
print "\nStep 5: Hash: add, update, exists, delete, keys, values\n";
print "----------------------------------------\n";
{
    my %cell = (name => "NAND2", area => 1.2);
    $cell{delay} = 0.05;                 # add
    $cell{area}  = 1.5;                  # update
    print "delay exists\n" if exists $cell{delay};
    print "Keys  : ", join(", ", sort keys %cell), "\n";
    print "Values: ", join(", ", map { $cell{$_} } sort keys %cell), "\n";
    delete $cell{delay};
    print "After delete: ", join(", ", sort keys %cell), "\n";
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 6: Looping over a hash: keys, values, each ----------
print "\nStep 6: Looping over a hash: keys, values, each\n";
print "----------------------------------------\n";
{
    my %pins = (clk => "input", rst_n => "input", y => "output");
    foreach my $k (sort keys %pins) { print "keys  : $k => $pins{$k}\n" }
    foreach my $v (sort values %pins) { print "values: $v\n" }
    while (my ($k, $v) = each %pins) { print "each  : $k => $v\n" }
}
print "Press Enter for the next step..."; <STDIN>;

# ---------- Step 7: Hash of hashes, hash of arrays, array of hashes ----------
print "\nStep 7: Hash of hashes, hash of arrays, array of hashes\n";
print "----------------------------------------\n";
{
    my %lib = (
        NAND2 => { area => 1.2, delay => 0.05 },
        INV   => { area => 0.6, delay => 0.02 },
    );
    print "INV delay   : $lib{INV}->{delay} ns\n";

    my %ports = (inputs => ["clk", "a", "b"], outputs => ["y"]);
    print "Inputs      : @{ $ports{inputs} }\n";
    print "First input : $ports{inputs}->[0]\n";

    my @results = ({ test => "add_test", status => "PASS" },
                   { test => "sub_test", status => "FAIL" });
    print "Second test : $results[1]->{test} = $results[1]->{status}\n";
}
print "Press Enter for the next step..."; <STDIN>;

print "\nExperiment 4 finished.\n";
