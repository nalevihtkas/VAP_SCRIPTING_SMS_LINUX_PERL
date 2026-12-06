package MathTools;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT = ('add', 'subt');          # exported automatically

sub add  { my ($x, $y) = @_; return $x + $y; }
sub subt { my ($x, $y) = @_; return $x - $y; }

1;   # a module must end with a true value
