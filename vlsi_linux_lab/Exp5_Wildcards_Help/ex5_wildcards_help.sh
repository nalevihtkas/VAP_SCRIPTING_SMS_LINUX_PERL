#!/bin/bash
# Exercise 5 : Wildcards and Help
# Goal : Pick groups of files with * and ?, and get help on any command.
#
# How to run :  cd Exp5_Wildcards_Help
#               bash ex5_wildcards_help.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

# ---- Files needed for this exercise (created automatically) ----
touch fifo1.v fifo2.v fifoA.v fifo_ctrl.sv tb_fifo.v tb_uart.v
touch uart_tx.v uart_rx.v spi_master.v alu.v alu.sv mux2.v mux4.v

echo "=============================================="
echo " Exercise 5 : Wildcards and Help"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: See all files'
echo '   13 design files'
echo '$ ls'
ls
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: All Verilog files'
echo '   * = any characters'
echo '$ ls *.v'
ls *.v
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: All SystemVerilog files'
echo '   names ending in .sv'
echo '$ ls *.sv'
ls *.sv
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: All testbenches'
echo '   names starting with tb_'
echo '$ ls tb_*'
ls tb_*
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: Names containing uart'
echo '   uart anywhere in the name'
echo '$ ls *uart*'
ls *uart*
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: Exactly one character'
echo '   ? = exactly one character'
echo '$ ls fifo?.v'
ls fifo?.v
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: One character from a list'
echo '   [24] = 2 or 4'
echo '$ ls mux[24].v'
ls mux[24].v
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Short description of a command'
echo '   whatis = one-line help'
echo '$ whatis ls'
whatis ls
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Find commands by keyword'
echo '   apropos = search help by keyword'
echo '$ apropos compress'
apropos compress
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Quick help of a command'
echo '   --help = built-in help'
echo '$ ls --help | head -8'
ls --help | head -8
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 5 finished."
