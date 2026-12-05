#!/bin/bash
# Exercise 6 : File Permissions
# Goal : Read permissions, make a run script executable and protect your files.
#
# How to run :  cd Exp6_Permissions
#               bash ex6_permissions.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

# ---- Files needed for this exercise (created automatically) ----
cat > run_sim.sh << 'EOF'
#!/bin/bash
echo "Compiling alu.v ..."
echo "Running simulation ..."
echo "TEST PASSED"
EOF
chmod 644 run_sim.sh
echo "module alu; endmodule" > alu.v
mkdir shared

echo "=============================================="
echo " Exercise 6 : File Permissions"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: Look at the permissions'
echo '   -rw-r--r-- : owner rw, group r, others r'
echo '$ ls -l run_sim.sh'
ls -l run_sim.sh
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: Try to run the script'
echo '   FAILS: no x (execute) permission'
echo '$ ./run_sim.sh'
./run_sim.sh
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: Give the owner execute permission'
echo '   u = owner (user), + = add, x = execute'
echo '$ chmod u+x run_sim.sh'
chmod u+x run_sim.sh
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: Check'
echo '   now -rwxr--r--'
echo '$ ls -l run_sim.sh'
ls -l run_sim.sh
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: Run the script'
echo '   it runs now'
echo '$ ./run_sim.sh'
./run_sim.sh
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: Make alu.v private'
echo '   remove read+write from group and others'
echo '$ chmod go-rw alu.v'
chmod go-rw alu.v
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: Check'
echo '   -rw------- : only the owner'
echo '$ ls -l alu.v'
ls -l alu.v
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Let everyone read it again'
echo '   a = all, + r = add read'
echo '$ chmod a+r alu.v'
chmod a+r alu.v
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Check'
echo '   -rw-r--r--'
echo '$ ls -l alu.v'
ls -l alu.v
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Look at a folder'\''s permissions'
echo '   -d = show the folder itself'
echo '$ ls -ld shared'
ls -ld shared
read -p "Press Enter for the next step..."

# Step 11
echo ""
echo 'Step 11: Let the group add files'
echo '   group can now write into the folder'
echo '$ chmod g+w shared'
chmod g+w shared
read -p "Press Enter for the next step..."

# Step 12
echo ""
echo 'Step 12: Check'
echo '   drwxrwxr-x'
echo '$ ls -ld shared'
ls -ld shared
read -p "Press Enter for the next step..."

# Step 13
echo ""
echo 'Step 13: Numbers: 755'
echo '   7=rwx 5=r-x 5=r-x'
echo '$ chmod 755 run_sim.sh'
chmod 755 run_sim.sh
read -p "Press Enter for the next step..."

# Step 14
echo ""
echo 'Step 14: Check'
echo '   -rwxr-xr-x'
echo '$ ls -l run_sim.sh'
ls -l run_sim.sh
read -p "Press Enter for the next step..."

# Step 15
echo ""
echo 'Step 15: Numbers: 600'
echo '   6=rw- 0=--- 0=---'
echo '$ chmod 600 alu.v'
chmod 600 alu.v
read -p "Press Enter for the next step..."

# Step 16
echo ""
echo 'Step 16: Check'
echo '   -rw-------'
echo '$ ls -l alu.v'
ls -l alu.v
read -p "Press Enter for the next step..."

# Step 17
echo ""
echo 'Step 17: Numbers: 644'
echo '   6=rw- 4=r-- 4=r--'
echo '$ chmod 644 alu.v'
chmod 644 alu.v
read -p "Press Enter for the next step..."

# Step 18
echo ""
echo 'Step 18: Check'
echo '   -rw-r--r--'
echo '$ ls -l alu.v'
ls -l alu.v
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 6 finished."
