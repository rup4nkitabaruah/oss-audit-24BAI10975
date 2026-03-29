#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Your Name | Roll: 22BCE1234
# Purpose: Checks permissions and sizes of key directories

# List of directories to audit
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "=============================================="
echo "         DISK AND PERMISSION AUDITOR         "
echo "=============================================="
printf "%-15s %-30s %-10s\n" "Directory" "Permissions / Owner / Group" "Size"
echo "----------------------------------------------"

# for loop: go through each directory one by one
for DIR in "${DIRS[@]}"; do
    # Check if directory exists before checking it
    if [ -d "$DIR" ]; then
        # awk extracts columns from ls output
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        # du gives disk usage, cut removes the path
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-15s %-30s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        echo "$DIR => Does not exist on this system"
    fi
done

echo ""
echo "--- Git Config File Check ---"

# Check Git-specific locations
GIT_LOCATIONS=("$HOME/.gitconfig" "/usr/bin/git" "/etc/gitconfig")

for GLOC in "${GIT_LOCATIONS[@]}"; do
    if [ -e "$GLOC" ]; then
        PERMS=$(ls -ld "$GLOC" | awk '{print $1, $3, $4}')
        echo "FOUND    : $GLOC"
        echo "Details  : $PERMS"
    else
        echo "NOT FOUND: $GLOC"
    fi
    echo ""
done

echo "=============================================="

