#!/bin/bash
# Exercise 1 : Folders and Navigation
# Goal : Make the folders of an RTL project and move between them.
#
# How to run :  cd Exp1_Folders
#               bash ex1_folders.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

echo "=============================================="
echo " Exercise 1 : Folders and Navigation"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: Make a project folder'
echo '   mkdir = make a new folder'
echo '$ mkdir alu_proj'
mkdir alu_proj
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: Go into the folder'
echo '   cd = change folder'
echo '$ cd alu_proj'
cd alu_proj
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: Where am I?'
echo '   pwd = print the current folder path'
echo '$ pwd'
pwd
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: Make the project sub-folders'
echo '   one mkdir can make many folders'
echo '$ mkdir rtl tb sim scripts'
mkdir rtl tb sim scripts
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: List the folders'
echo '   ls = list what is in this folder'
echo '$ ls'
ls
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: Create empty design and testbench files'
echo '   touch = create an empty file'
echo '$ touch rtl/alu.v tb/tb_alu.v'
touch rtl/alu.v tb/tb_alu.v
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: List the files inside rtl and tb'
echo '   ls can list other folders too'
echo '$ ls rtl tb'
ls rtl tb
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Create a hidden tool setup file'
echo '   files starting with . are hidden'
echo '$ touch .synopsys_dc.setup'
touch .synopsys_dc.setup
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Plain ls does not show hidden files'
echo '   the hidden file is not shown'
echo '$ ls'
ls
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Show hidden files too'
echo '   -a = all files, including hidden'
echo '$ ls -a'
ls -a
read -p "Press Enter for the next step..."

# Step 11
echo ""
echo 'Step 11: Long listing'
echo '   -l = long list: permissions, owner, size, date'
echo '$ ls -l'
ls -l
read -p "Press Enter for the next step..."

# Step 12
echo ""
echo 'Step 12: Make folders inside folders in one go'
echo '   -p = also make the parent folders'
echo '$ mkdir -p syn/reports/timing'
mkdir -p syn/reports/timing
read -p "Press Enter for the next step..."

# Step 13
echo ""
echo 'Step 13: Go into rtl'
echo '   move into the rtl folder'
echo '$ cd rtl'
cd rtl
read -p "Press Enter for the next step..."

# Step 14
echo ""
echo 'Step 14: Check where you are'
echo '   you are now inside rtl'
echo '$ pwd'
pwd
read -p "Press Enter for the next step..."

# Step 15
echo ""
echo 'Step 15: Go back up one level'
echo '   .. = the folder above'
echo '$ cd ..'
cd ..
read -p "Press Enter for the next step..."

# Step 16
echo ""
echo 'Step 16: Check again'
echo '   back in alu_proj'
echo '$ pwd'
pwd
read -p "Press Enter for the next step..."

# Step 17
echo ""
echo 'Step 17: Go to your home folder'
echo '   ~ = your home folder'
echo '$ cd ~'
cd ~
read -p "Press Enter for the next step..."

# Step 18
echo ""
echo 'Step 18: Check again'
echo '   this is your home folder'
echo '$ pwd'
pwd
read -p "Press Enter for the next step..."

# Step 19
echo ""
echo 'Step 19: Go back to the previous folder'
echo '   cd - = go back to where you were'
echo '$ cd -'
cd -
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 1 finished."
