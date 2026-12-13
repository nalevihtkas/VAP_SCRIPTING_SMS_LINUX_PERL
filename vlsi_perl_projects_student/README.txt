Perl for VLSI Students - Projects (Student Package)
===================================================
Do these after Experiments 1 to 7. Works on Red Hat Linux, Ubuntu and WSL (needs Perl 5).

WHAT IS IN THIS PACKAGE
  VLSI_Perl_Projects_Student_Steps.pdf   <- short step list for both projects (start here)

  Exp8_Simple_Project/   ALU Test Checker (8 steps)
     Exp8_Simple_Project_Questions.pdf   <- full questions for every step
     setup_alu.pl                        <- creates the input files
     AluReport.pm                        <- given module (do not change it)
     alu_check.pl                        <- STARTER program: write your code in each step

  Exp9_Complex_Project/  Mini SoC Sign-off Tool (10 steps)
     Exp9_Complex_Project_Questions.pdf  <- full questions for every step
     setup_soc.pl                        <- creates the input files
     LogTools.pm, Timing.pm              <- given modules (do not change them)
     soc_signoff.pl                      <- STARTER program: write your code in each step

HOW TO WORK
  1. Go into the project folder:            cd Exp8_Simple_Project
  2. Create the input files (once):         perl setup_alu.pl
  3. Open the starter program in an editor. The shared variables are already declared at
     the top. Each step has its task written as comments. Write your code in the step and
     delete the line  print "(step not written yet)\n";
  4. Run your program after every step:     perl alu_check.pl
     Press Enter after each step to go to the next one.
  5. At the end, fill in the "Final answers" table in the Student Steps PDF.

  Need fresh input files? Run the setup program again (perl setup_alu.pl / perl setup_soc.pl).
  Always run your program from inside its folder, so  use lib '.'  finds the .pm modules.

RULES
  Use only what you learned in Experiments 1 to 7.
  Do not change the setup programs or the given modules.

If you see  $'\r': command not found  or strange errors after editing on Windows, fix the
line endings once inside the folder:   sed -i 's/\r$//' *.pl *.pm
