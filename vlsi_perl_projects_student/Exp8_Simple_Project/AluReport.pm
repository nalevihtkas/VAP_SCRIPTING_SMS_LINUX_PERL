package AluReport;
use strict;
use warnings;
use Exporter 'import';
our @EXPORT    = ('status_line');    # exported automatically
our @EXPORT_OK = ('banner');         # exported only on request

# status_line("Errors", 2)  ->  "Errors     : 2"
sub status_line {
    my ($name, $value) = @_;
    my $text = $name;
    $text .= " " while length($text) < 10;     # pad the name to 10 characters
    return "$text : $value";
}

# banner("ALU report")  ->  "==== ALU report ===="
sub banner {
    my ($title) = @_;
    return "==== $title ====";
}

1;   # a module must end with a true value
