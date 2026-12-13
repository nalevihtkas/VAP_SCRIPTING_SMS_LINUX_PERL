#!/usr/bin/perl
# gen_module.pl - creates a 2-input AND gate Verilog module
use strict;
use warnings;

# Ask a question, read the answer, clean it and check it is a valid Verilog name
sub ask {
    my ($question) = @_;
    print $question;
    my $answer = <STDIN>;
    die "No input given\n" unless defined $answer;
    chomp($answer);
    $answer =~ s/^\s+|\s+$//g;
    die "'$answer' is not a valid Verilog name\n"
        unless $answer =~ /^[A-Za-z_][A-Za-z0-9_]*$/;
    return $answer;
}

my $module = ask("Enter the module name : ");
my $in1    = ask("Enter the 1st input   : ");
my $in2    = ask("Enter the 2nd input   : ");
my $out    = ask("Enter the output      : ");

my $file = "$module.v";
open(my $vlog, '>', $file) or die "Cannot create $file: $!\n";

print $vlog "module $module ($in1, $in2, $out);\n\n";
print $vlog "    input  $in1, $in2;\n";
print $vlog "    output $out;\n\n";
print $vlog "    assign $out = $in1 & $in2;\n\n";
print $vlog "endmodule\n";

close($vlog);
print "Module written to $file\n";
