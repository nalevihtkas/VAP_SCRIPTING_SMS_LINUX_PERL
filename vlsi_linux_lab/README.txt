Linux Commands for VLSI Students - Beginner Lab
================================================
Works on Red Hat Linux (RHEL, Rocky, Alma, CentOS) and Ubuntu.

FOLDERS
  Every experiment has its own folder with one script and one PDF:
     Exp1_Folders/
        ex1_folders.sh      <- the script you run
        Exp1_Folders.pdf    <- explanation of every step
  VLSI Linux Lab Manual (all experiments).pdf = all 8 in one PDF

HOW TO RUN
  cd vlsi_linux_lab/Exp1_Folders
  bash ex1_folders.sh
  Read the output of each step, then press Enter. Ctrl+C stops.
  All files of the experiment are created in that same folder.

RUN AGAIN
  The files from the first run are still there, so some steps
  (like mkdir) will say "File exists". For a clean run, unzip a
  fresh copy of the lab.

EXPERIMENTS
  Exp1_Folders                 mkdir, cd, pwd, touch, ls
  Exp2_Copy_Move_Delete        cp, mv, rm, rmdir
  Exp3_View_Search             cat, head, tail, grep, wc, less
  Exp4_Redirect_Pipe_Sort      >, >>, <, |, sort, who
  Exp5_Wildcards_Help          *, ?, [ ], whatis, apropos, --help
  Exp6_Permissions             ls -l, chmod
  Exp7_Compress_Compare_Find   gzip, gunzip, zcat, file, diff, find, tar
  Exp8_Regression_Check        mini project using all of the above

If you see  $'\r': command not found  the files were edited on Windows.
Fix once inside the experiment folder:   sed -i 's/\r$//' *.sh
