package Timing;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT_OK = ('read_timing', 'worst_path');    # exported only on request

# read_timing("file.rpt") returns an array of hashes:
#   ( { slack => -0.27, block => "fifo", path => "wr_ptr_reg[2] -> full_reg" }, ... )
sub read_timing {
    my ($file) = @_;
    my @paths;
    open(my $fh, '<', $file) or die "Cannot open $file: $!";
    while (my $line = <$fh>) {
        chomp($line);
        if ($line =~ /^(-?\d+\.\d+)\s+(\w+)\s+(.+)$/) {
            push @paths, { slack => $1, block => $2, path => $3 };
        }
    }
    close($fh);
    return @paths;
}

# worst_path(@paths) returns the path with the smallest slack
sub worst_path {
    my @paths = @_;
    my $worst = $paths[0];
    foreach my $p (@paths) {
        $worst = $p if $p->{slack} < $worst->{slack};
    }
    return $worst;
}

1;
