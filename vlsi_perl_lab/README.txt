Perl for VLSI Students - Beginner Lab
=====================================
Works on Red Hat Linux (RHEL, Rocky, Alma, CentOS), Ubuntu and WSL.
Needs Perl 5 (already installed on most systems; check with: perl -v)
  If missing:  Red Hat: sudo dnf install perl    Ubuntu: sudo apt install perl

FOLDERS
  Every experiment has its own folder with one program and one PDF:
     Exp1_Variables/
        ex1_variables.pl      <- the program you run
        Exp1_Variables.pdf    <- code, explanation and output of every step
  Perl Lab Manual (all experiments).pdf = all 7 in one PDF

HOW TO RUN
  cd vlsi_perl_lab/Exp1_Variables
  perl ex1_variables.pl
  Read the output of each step, then press Enter. Ctrl+C stops.

EXPERIMENTS
  Exp1_Variables          scalars, arrays, hashes, true/false, quotes, my/our scope
  Exp2_Operators_Strings  arithmetic, assignment, comparisons, && || !, . .=,
                          length lc uc index rindex
  Exp3_Decisions_Loops    if, elsif, unless, for, foreach, while, do-while,
                          until, nested loops, given-when, goto
  Exp4_Arrays_Hashes      index, slices, push pop shift unshift, lists, split,
                          join, scalar, hash operations, keys values each,
                          hash of hashes / arrays, array of hashes
  Exp5_Regex              =~ !~ m// s/// s///g qr// $1 $& ^ $ \b,
                          \d \w \s [ ] [^ ], + * ? {m} {m,} {m,n}, greedy/lazy
  Exp6_File_Handling      open > < >>, read line/whole file, chomp, die, $!,
                          -e -s -r -w -x, rename, unlink
  Exp7_Modules_Packages   .pm modules, @EXPORT, @EXPORT_OK, use lib, packages

Exp7 must be run from inside its folder (the .pm files are found with use lib '.').
