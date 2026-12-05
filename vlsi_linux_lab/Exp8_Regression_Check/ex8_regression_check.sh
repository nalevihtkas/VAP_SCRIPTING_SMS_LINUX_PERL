#!/bin/bash
# Exercise 8 : Mini Project: Check a Regression
# Goal : Use the commands you learned to check the results of 4 test runs.
#
# How to run :  cd Exp8_Regression_Check
#               bash ex8_regression_check.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

# ---- Files needed for this exercise (created automatically) ----
mkdir logs
printf "UVM_INFO @ 0: add_test started\nUVM_INFO @ 50: done\nTEST PASSED\n" > logs/add_test.log
printf "UVM_INFO @ 0: sub_test started\nUVM_ERROR @ 30: SUB mismatch exp=6 got=4\nUVM_ERROR @ 60: SUB mismatch exp=1 got=9\nTEST FAILED\n" > logs/sub_test.log
printf "UVM_INFO @ 0: and_test started\nUVM_INFO @ 50: done\nTEST PASSED\n" > logs/and_test.log
printf "UVM_INFO @ 0: rand_test started\nUVM_ERROR @ 70: carry mismatch exp=1 got=0\nTEST FAILED\n" > logs/rand_test.log

echo "=============================================="
echo " Exercise 8 : Mini Project: Check a Regression"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: See the test logs'
echo '   4 test logs'
echo '$ ls logs'
ls logs
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: Last line of every log = the result'
echo '   tail on many files at once'
echo '$ tail -n 1 logs/*.log'
tail -n 1 logs/*.log
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: Which tests failed?'
echo '   -l = show only file names'
echo '$ grep -l "TEST FAILED" logs/*.log'
grep -l "TEST FAILED" logs/*.log
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: How many tests passed?'
echo '   count the passing files'
echo '$ grep -l "TEST PASSED" logs/*.log | wc -l'
grep -l "TEST PASSED" logs/*.log | wc -l
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: Show all errors'
echo '   error lines with the file name'
echo '$ grep UVM_ERROR logs/*.log'
grep UVM_ERROR logs/*.log
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: Errors per test'
echo '   count per file'
echo '$ grep -c UVM_ERROR logs/*.log'
grep -c UVM_ERROR logs/*.log
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: Pass / fail summary'
echo '   -h hides names, uniq -c counts'
echo '$ grep -h TEST logs/*.log | sort | uniq -c'
grep -h TEST logs/*.log | sort | uniq -c
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Save all errors in a report'
echo '   > saves the report'
echo '$ grep UVM_ERROR logs/*.log > error_report.txt'
grep UVM_ERROR logs/*.log > error_report.txt
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Read the report'
echo '   the report'
echo '$ cat error_report.txt'
cat error_report.txt
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Count the errors in the report'
echo '   3 errors in total'
echo '$ wc -l error_report.txt'
wc -l error_report.txt
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 8 finished."
