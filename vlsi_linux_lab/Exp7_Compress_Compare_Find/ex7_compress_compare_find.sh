#!/bin/bash
# Exercise 7 : Compress, Compare and Find
# Goal : Compress a big waveform file, compare outputs with diff, find files and make an archive.
#
# How to run :  cd Exp7_Compress_Compare_Find
#               bash ex7_compress_compare_find.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

# ---- Files needed for this exercise (created automatically) ----
echo "\$timescale 1ns \$end" > dump.vcd
yes "b0101 y" | head -150000 >> dump.vcd
printf "op=ADD y=7\nop=SUB y=6\nop=AND y=1\n" > expected.txt
printf "op=ADD y=7\nop=SUB y=4\nop=AND y=1\n" > actual.txt
echo "assign y = a + b;" > alu_v1.v
echo "assign y = a - b;" > alu_v2.v
mkdir logs
echo "TEST PASSED" > logs/test1.log
echo "TEST FAILED" > logs/test2.log

echo "=============================================="
echo " Exercise 7 : Compress, Compare and Find"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: See the files and sizes'
echo '   -h = sizes in K / M'
echo '$ ls -lh'
ls -lh
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: Compress the waveform'
echo '   gzip = compress the file'
echo '$ gzip dump.vcd'
gzip dump.vcd
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: Check the new size'
echo '   dump.vcd.gz is much smaller'
echo '$ ls -lh'
ls -lh
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: Read the compressed file without opening it'
echo '   zcat = print a .gz file'
echo '$ zcat dump.vcd.gz | head -3'
zcat dump.vcd.gz | head -3
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: Uncompress'
echo '   gunzip = get the original back'
echo '$ gunzip dump.vcd.gz'
gunzip dump.vcd.gz
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: Check'
echo '   dump.vcd is back'
echo '$ ls -lh'
ls -lh
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: What type is each file?'
echo '   file = what kind of file is it'
echo '$ file alu_v1.v dump.vcd logs'
file alu_v1.v dump.vcd logs
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Compare expected with actual output'
echo '   diff = show the different lines'
echo '$ diff expected.txt actual.txt'
diff expected.txt actual.txt
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Compare two versions of the design'
echo '   what changed in the RTL'
echo '$ diff alu_v1.v alu_v2.v'
diff alu_v1.v alu_v2.v
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Find all Verilog files'
echo '   find = search folders for files'
echo '$ find . -name "*.v"'
find . -name "*.v"
read -p "Press Enter for the next step..."

# Step 11
echo ""
echo 'Step 11: Find all log files'
echo '   the logs are in the logs folder'
echo '$ find . -name "*.log"'
find . -name "*.log"
read -p "Press Enter for the next step..."

# Step 12
echo ""
echo 'Step 12: Find big files (over 1 MB)'
echo '   +1M = bigger than 1 MB'
echo '$ find . -size +1M'
find . -size +1M
read -p "Press Enter for the next step..."

# Step 13
echo ""
echo 'Step 13: Pack the logs folder into one file'
echo '   tar -czf = create a compressed archive'
echo '$ tar -czf logs.tar.gz logs'
tar -czf logs.tar.gz logs
read -p "Press Enter for the next step..."

# Step 14
echo ""
echo 'Step 14: List what is inside the archive'
echo '   t = list contents'
echo '$ tar -tzf logs.tar.gz'
tar -tzf logs.tar.gz
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 7 finished."
