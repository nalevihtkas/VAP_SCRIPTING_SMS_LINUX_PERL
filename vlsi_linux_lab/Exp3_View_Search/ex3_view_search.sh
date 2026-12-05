#!/bin/bash
# Exercise 3 : View and Search Files
# Goal : Read a Verilog file and find the errors in a simulation log.
#
# How to run :  cd Exp3_View_Search
#               bash ex3_view_search.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

# ---- Files needed for this exercise (created automatically) ----
mkdir rtl
cat > rtl/adder.v << 'EOF'
module adder (input [3:0] a, b, output [4:0] sum);
  assign sum = a + b;
endmodule
EOF
cat > sim.log << 'EOF'
UVM_INFO @ 0: Running test alu_test
UVM_INFO @ 10: Reset done
UVM_INFO @ 20: ADD a=3 b=4 y=7
UVM_INFO @ 30: SUB a=9 b=2 y=7
UVM_WARNING @ 40: X detected on carry
UVM_INFO @ 50: AND a=5 b=3 y=1
UVM_ERROR @ 60: SUB mismatch exp=6 got=4
UVM_INFO @ 70: OR a=5 b=2 y=7
UVM_ERROR @ 80: XOR mismatch exp=6 got=7
UVM_INFO @ 90: Test finished
Errors: 2  Warnings: 1
TEST FAILED
EOF

echo "=============================================="
echo " Exercise 3 : View and Search Files"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: Show the whole Verilog file'
echo '   cat = print the whole file'
echo '$ cat rtl/adder.v'
cat rtl/adder.v
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: Show the whole log'
echo '   the full simulation log'
echo '$ cat sim.log'
cat sim.log
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: Show only the first 3 lines'
echo '   head = first lines'
echo '$ head -3 sim.log'
head -3 sim.log
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: Show only the last 2 lines'
echo '   tail = last lines (the result is at the end)'
echo '$ tail -2 sim.log'
tail -2 sim.log
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: Find the error lines'
echo '   grep = find lines that contain a word'
echo '$ grep UVM_ERROR sim.log'
grep UVM_ERROR sim.log
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: Find the warning (any case)'
echo '   -i = ignore upper/lower case'
echo '$ grep -i "x detected" sim.log'
grep -i "x detected" sim.log
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: Show line numbers of the errors'
echo '   -n = show line numbers'
echo '$ grep -n UVM_ERROR sim.log'
grep -n UVM_ERROR sim.log
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Count the errors'
echo '   -c = count matching lines'
echo '$ grep -c UVM_ERROR sim.log'
grep -c UVM_ERROR sim.log
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Hide the INFO lines'
echo '   -v = lines that do NOT match'
echo '$ grep -v UVM_INFO sim.log'
grep -v UVM_INFO sim.log
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Count lines, words, characters'
echo '   wc = word count: lines words characters'
echo '$ wc sim.log'
wc sim.log
read -p "Press Enter for the next step..."

# Step 11
echo ""
echo 'Step 11: Count only lines'
echo '   -l = lines only'
echo '$ wc -l sim.log'
wc -l sim.log
read -p "Press Enter for the next step..."

# Step 12
echo ""
echo 'Step 12: Count lines of Verilog'
echo '   size of the design in lines'
echo '$ wc -l rtl/adder.v'
wc -l rtl/adder.v
read -p "Press Enter for the next step..."

# Step 13
echo ""
echo 'Step 13: Read the log page by page'
echo '   less: Space = next page, q = quit'
echo '$ less sim.log'
less sim.log
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 3 finished."
