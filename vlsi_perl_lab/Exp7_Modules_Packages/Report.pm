package Report;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT_OK = ('pass_msg', 'fail_msg');   # exported only on request

sub pass_msg { my ($test) = @_; return "$test : PASSED"; }
sub fail_msg { my ($test) = @_; return "$test : FAILED"; }

1;
