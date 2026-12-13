#!/usr/bin/perl
# gen_tb.pl - reads a Verilog module and creates its testbench
use strict;
use warnings;

print "Enter the module file name (e.g. and2 or and2.v): ";
my $fn = <STDIN>;
die "No input given\n" unless defined $fn;
chomp($fn);
$fn =~ s/^\s+|\s+$//g;
$fn =~ s/\.v$//;

open(my $in, '<', "$fn.v") or die "Cannot open $fn.v: $!\n";
my @lines = <$in>;
close($in);

my $module = '';
my @inputs;
my @outputs;

foreach my $line (@lines) {
    $line =~ s{//.*}{};
    if ($line =~ /^\s*module\s+(\w+)/) {
        $module = $1;
    }
    elsif ($line =~ /^\s*input\s+(.*?);/) {
        push @inputs, split_names($1);
    }
    elsif ($line =~ /^\s*output\s+(.*?);/) {
        push @outputs, split_names($1);
    }
}

die "No 'module' line found in $fn.v\n" unless $module;
die "No 'input' line found in $fn.v\n"  unless @inputs;
die "No 'output' line found in $fn.v\n" unless @outputs;

# Turn "a, b" or "reg y" into a clean list of names
sub split_names {
    my ($list) = @_;
    $list =~ s/\b(reg|wire)\b//g;
    my @names = split /,/, $list;
    s/^\s+|\s+$//g for @names;
    return grep { $_ ne '' } @names;
}

my $tb    = "${module}_tb";
my $n     = scalar @inputs;
my $combo = 2 ** $n;

my $ports   = join(", ", map { ".$_($_)" } @inputs, @outputs);
my $format  = join(" ",  map { "$_=%b" }   @inputs, @outputs);
my $signals = join(", ", @inputs, @outputs);

open(my $out, '>', "$tb.v") or die "Cannot create $tb.v: $!\n";

print $out "`timescale 1ns/1ps\n\n";
print $out "module $tb;\n\n";
print $out "    reg  ", join(", ", @inputs),  ";\n";
print $out "    wire ", join(", ", @outputs), ";\n\n";
print $out "    integer i;\n\n";
print $out "    $module uut ($ports);\n\n";
print $out "    initial begin\n";
print $out "        \$dumpfile(\"$tb.vcd\");\n";
print $out "        \$dumpvars(0, $tb);\n";
print $out "        \$monitor(\"time=%0d $format\", \$time, $signals);\n\n";
print $out "        for (i = 0; i < $combo; i = i + 1) begin\n";
print $out "            {", join(", ", @inputs), "} = i;\n";
print $out "            #10;\n";
print $out "        end\n\n";
print $out "        \$finish;\n";
print $out "    end\n\n";
print $out "endmodule\n";

close($out);
print "Testbench written to $tb.v\n";
