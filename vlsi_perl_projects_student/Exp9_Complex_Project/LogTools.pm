package LogTools;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT = ('parse_log');          # exported automatically

# parse_log("file.log") reads one UVM log and returns a list:
#   (status, number of warnings, coverage, all the UVM_ERROR lines)
sub parse_log {
    my ($file) = @_;
    my ($status, $warnings, $coverage) = ("UNKNOWN", 0, 0);
    my @errors;
    open(my $fh, '<', $file) or die "Cannot open $file: $!";
    while (my $line = <$fh>) {
        chomp($line);
        if    ($line =~ /^UVM_ERROR/)   { push @errors, $line }
        elsif ($line =~ /^UVM_WARNING/) { $warnings++ }
        if ($line =~ /coverage=(\d+)/)  { $coverage = $1 }
        if ($line =~ /^TEST (PASSED|FAILED)$/) { $status = ($1 eq "PASSED") ? "PASS" : "FAIL" }
    }
    close($fh);
    return ($status, $warnings, $coverage, @errors);
}

1;   # a module must end with a true value
