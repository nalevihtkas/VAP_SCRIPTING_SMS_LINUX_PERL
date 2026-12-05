#!/bin/bash
# Exercise 2 : Copy, Move, Rename, Delete
# Goal : Back up a Verilog file before you change it, then tidy up.
#
# How to run :  cd Exp2_Copy_Move_Delete
#               bash ex2_copy_move_delete.sh
# After every step, read the output, then press Enter for the next step.
# Press Ctrl+C at any time to stop.

# ---- Files needed for this exercise (created automatically) ----
mkdir rtl
cat > rtl/alu.v << 'EOF'
module alu (input [3:0] a, b, input [1:0] op, output reg [3:0] y);
  always @(*)
    case (op)
      2'b00: y = a + b;
      2'b01: y = a - b;
      2'b10: y = a & b;
      default: y = a | b;
    endcase
endmodule
EOF

echo "=============================================="
echo " Exercise 2 : Copy, Move, Rename, Delete"
echo " Files are created in this folder"
echo "=============================================="
read -p "Press Enter to start..."

# Step 1
echo ""
echo 'Step 1: See the design file'
echo '   the starting file'
echo '$ ls rtl'
ls rtl
read -p "Press Enter for the next step..."

# Step 2
echo ""
echo 'Step 2: Copy the file (make a backup)'
echo '   cp = copy: cp old new'
echo '$ cp rtl/alu.v rtl/alu_backup.v'
cp rtl/alu.v rtl/alu_backup.v
read -p "Press Enter for the next step..."

# Step 3
echo ""
echo 'Step 3: Check the copy'
echo '   now there are two files'
echo '$ ls rtl'
ls rtl
read -p "Press Enter for the next step..."

# Step 4
echo ""
echo 'Step 4: Make a backups folder'
echo '   a place for old versions'
echo '$ mkdir backups'
mkdir backups
read -p "Press Enter for the next step..."

# Step 5
echo ""
echo 'Step 5: Move the backup into it'
echo '   mv = move'
echo '$ mv rtl/alu_backup.v backups/'
mv rtl/alu_backup.v backups/
read -p "Press Enter for the next step..."

# Step 6
echo ""
echo 'Step 6: Check rtl'
echo '   the backup has left rtl'
echo '$ ls rtl'
ls rtl
read -p "Press Enter for the next step..."

# Step 7
echo ""
echo 'Step 7: Check backups'
echo '   the backup is here now'
echo '$ ls backups'
ls backups
read -p "Press Enter for the next step..."

# Step 8
echo ""
echo 'Step 8: Rename the backup'
echo '   mv old-name new-name = rename'
echo '$ mv backups/alu_backup.v backups/alu_v1.v'
mv backups/alu_backup.v backups/alu_v1.v
read -p "Press Enter for the next step..."

# Step 9
echo ""
echo 'Step 9: Check the new name'
echo '   renamed to alu_v1.v'
echo '$ ls backups'
ls backups
read -p "Press Enter for the next step..."

# Step 10
echo ""
echo 'Step 10: Make a temporary copy'
echo '   a file we will delete'
echo '$ cp rtl/alu.v rtl/temp.v'
cp rtl/alu.v rtl/temp.v
read -p "Press Enter for the next step..."

# Step 11
echo ""
echo 'Step 11: Delete it'
echo '   rm = remove (delete) a file'
echo '$ rm rtl/temp.v'
rm rtl/temp.v
read -p "Press Enter for the next step..."

# Step 12
echo ""
echo 'Step 12: Check'
echo '   temp.v is gone'
echo '$ ls rtl'
ls rtl
read -p "Press Enter for the next step..."

# Step 13
echo ""
echo 'Step 13: Make an empty folder'
echo '   an empty folder'
echo '$ mkdir tempdir'
mkdir tempdir
read -p "Press Enter for the next step..."

# Step 14
echo ""
echo 'Step 14: Remove the empty folder'
echo '   rmdir = remove an EMPTY folder'
echo '$ rmdir tempdir'
rmdir tempdir
read -p "Press Enter for the next step..."

# Step 15
echo ""
echo 'Step 15: Try rmdir on a folder that has files'
echo '   this FAILS: the folder is not empty'
echo '$ rmdir backups'
rmdir backups
read -p "Press Enter for the next step..."

# Step 16
echo ""
echo 'Step 16: Delete a folder with everything inside'
echo '   rm -r = delete folder and contents'
echo '$ rm -r backups'
rm -r backups
read -p "Press Enter for the next step..."

# Step 17
echo ""
echo 'Step 17: Check'
echo '   backups is gone'
echo '$ ls'
ls
read -p "Press Enter for the next step..."

echo ""
echo "Exercise 2 finished."
