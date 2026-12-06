Linux Commands for VLSI Students - Projects (after Experiments 1 to 8)
=====================================================================
Works on Red Hat Linux (RHEL, Rocky, Alma, CentOS) and Ubuntu.
Put these two folders next to Exp1 ... Exp8 inside vlsi_linux_lab/.

FOLDERS
  Exp9_Simple_Project/        4-bit up counter: one test run
     setup_counter.sh                      <- makes the INPUT files (folder delivery/)
     Exp9_Simple_Project_Questions.pdf     <- question sheet for students (12 questions)
     ex9_simple_project.sh                 <- SOLUTION, step by step like the labs
     Exp9_Simple_Project_Answers.pdf       <- answer key: command, explanation, output, final answer

  Exp10_Complex_Project/      Mini SoC (ALU + FIFO + UART): nightly regression sign-off
     setup_soc.sh                          <- makes the INPUT file soc_delivery.tar.gz
     Exp10_Complex_Project_Questions.pdf   <- question sheet for students (19 questions)
     ex10_complex_project.sh               <- SOLUTION, step by step like the labs
     Exp10_Complex_Project_Answers.pdf     <- answer key: command, explanation, output, final answer

HOW TO RUN (students)
  cd vlsi_linux_lab/Exp9_Simple_Project
  bash setup_counter.sh
  Then answer the questions in the Questions PDF by typing the commands yourself.

HOW TO RUN (solution / demo)
  cd vlsi_linux_lab/Exp9_Simple_Project
  bash ex9_simple_project.sh
  The solution script runs the setup script by itself if the input files are not there.
  Read the output of each command, then press Enter. Ctrl+C stops.

  Give students only setup_*.sh and the Questions PDF.
  Keep ex*_project.sh and the Answers PDF for the instructor.

RUN AGAIN
  Files from the first run are still there (cnt_proj, soc, ...), so mkdir will say
  "File exists". For a clean run, unzip a fresh copy.

NOTE
  Complex Project, Question 1 uses  tar -xzf  (x = extract). It is the same as
  tar -czf from Experiment 7, with c (create) changed to x (extract).

If you see  $'\r': command not found  the files were edited on Windows.
Fix once inside the project folder:   sed -i 's/\r$//' *.sh
