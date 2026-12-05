#!/bin/bash
# Exercise 4 : Redirection, Pipes and Sort
# Goal : Save command output into files, join files, sort a timing report and connect commands.
#
# How to run :  cd Exp4_Redirect_Pipe_Sort
#               bash ex4_redirect_pipe_sort.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

# ---- Files needed for this exercise (created automatically) ----
mkdir rtl
echo "module adder (input [3:0] a, b, output [4:0] s); assign s = a + b; endmodule" > rtl/adder.v
echo "module alu (input [3:0] a, b, output [3:0] y); assign y = a & b; endmodule" > rtl/alu.v
cat > timing.rpt << 'EOF'
0.45  b_reg[1] -> carry_reg
-0.12 a_reg[0] -> y_reg[3]
1.20  b_reg[0] -> y_reg[1]
-0.31 a_reg[3] -> carry_reg
0.08  op_reg[2] -> y_reg[0]
-0.05 b_reg[3] -> y_reg[3]
EOF
echo "TEST PASSED" > test1.log
echo "TEST FAILED" > test2.log
echo "TEST PASSED" > test3.log
echo "TEST PASSED" > test4.log

echo "=============================================="
echo " Exercise 4 : Redirection, Pipes and Sort"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: Save text into a new file'
echo '   > = save output into a file (overwrite)'
echo '$ echo "rtl/adder.v" > filelist.f'
echo "rtl/adder.v" > filelist.f
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: Look at the file'
echo '   one line so far'
echo '$ cat filelist.f'
cat filelist.f
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: Add a line to the end'
echo '   >> = add to the end (append)'
echo '$ echo "rtl/alu.v" >> filelist.f'
echo "rtl/alu.v" >> filelist.f
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: Look again'
echo '   now two lines'
echo '$ cat filelist.f'
cat filelist.f
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: Careful: > overwrites'
echo '   a single > replaces everything'
echo '$ echo "oops" > filelist.f'
echo "oops" > filelist.f
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: See the damage'
echo '   the two lines are gone'
echo '$ cat filelist.f'
cat filelist.f
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: Join two files into one'
echo '   cat a b > c = join files'
echo '$ cat rtl/adder.v rtl/alu.v > all_rtl.v'
cat rtl/adder.v rtl/alu.v > all_rtl.v
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Check the joined file'
echo '   both modules in one file'
echo '$ cat all_rtl.v'
cat all_rtl.v
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Look at the timing report'
echo '   first column = slack in ns'
echo '$ cat timing.rpt'
cat timing.rpt
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Sort by slack, smallest first'
echo '   sort -n = sort by number'
echo '$ sort -n timing.rpt'
sort -n timing.rpt
read -p "Press Enter for the next step..."

# Step 11
echo ""
echo 'Step 11: Sort, biggest first'
echo '   -r = reverse order'
echo '$ sort -nr timing.rpt'
sort -nr timing.rpt
read -p "Press Enter for the next step..."

# Step 12
echo ""
echo 'Step 12: Save the sorted report'
echo '   sort output saved with >'
echo '$ sort -n timing.rpt > sorted.rpt'
sort -n timing.rpt > sorted.rpt
read -p "Press Enter for the next step..."

# Step 13
echo ""
echo 'Step 13: Check the saved file'
echo '   the sorted report'
echo '$ cat sorted.rpt'
cat sorted.rpt
read -p "Press Enter for the next step..."

# Step 14
echo ""
echo 'Step 14: Read input from a file with <'
echo '   < = take input from a file'
echo '$ sort -n < timing.rpt'
sort -n < timing.rpt
read -p "Press Enter for the next step..."

# Step 15
echo ""
echo 'Step 15: Pipe: connect two commands'
echo '   | = send output of one command into the next'
echo '$ cat test1.log test2.log test3.log test4.log | grep PASSED'
cat test1.log test2.log test3.log test4.log | grep PASSED
read -p "Press Enter for the next step..."

# Step 16
echo ""
echo 'Step 16: Pipe three commands: count passed tests'
echo '   3 of 4 tests passed'
echo '$ cat test1.log test2.log test3.log test4.log | grep PASSED | wc -l'
cat test1.log test2.log test3.log test4.log | grep PASSED | wc -l
read -p "Press Enter for the next step..."

# Step 17
echo ""
echo 'Step 17: Who is logged in?'
echo '   who = users logged in now'
echo '$ who'
who
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 4 finished."
