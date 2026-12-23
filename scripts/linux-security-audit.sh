#!/bin/bash

# Project 02 - Linux Fundamentals
# Linux System and Security Audit

LAB_DIR="$HOME/linux-lab"
REPORT="$LAB_DIR/reports/linux-security-audit.txt"

mkdir -p "$LAB_DIR/reports"

{
    echo "LINUX SYSTEM AND SECURITY AUDIT"
    echo "================================"
    echo "Generated: $(date)"
    echo

    echo "1. OPERATING SYSTEM"
    grep '^PRETTY_NAME=' /etc/os-release
    uname -r
    echo

    echo "2. CPU INFORMATION"
    lscpu | grep -E '^(Architecture|CPU\(s\)|Model name):'
    echo

    echo "3. MEMORY USAGE"
    free -h
    echo

    echo "4. DISK USAGE"
    df -h /
    echo

    echo "5. SYSTEM UPTIME"
    uptime
    echo

    echo "6. USER PRIVILEGES"
    echo "User ID: $(id -u)"
    echo "Group ID: $(id -g)"

    if id -nG | grep -qw sudo; then
        echo "Sudo group membership: Yes"
    else
        echo "Sudo group membership: No"
    fi
    echo

    echo "7. FILE PERMISSION AUDIT"

    for file in confidential.txt hello.sh; do
        if [ -f "$LAB_DIR/documents/$file" ]; then
            stat -c '%a %A %n' "$LAB_DIR/documents/$file" |
                sed "s|$LAB_DIR/||g"
        else
            echo "$file: Not found"
        fi
    done
    echo

    echo "8. FAILED SYSTEM SERVICES"
    systemctl --failed --no-pager
    echo

    echo "9. INSTALLED TOOLS"
    tree --version
    htop --version
    curl --version | head -n 1
    echo

    echo "================================"
    echo "AUDIT COMPLETE"

} > "$REPORT" 2>&1

echo "Security audit report generated."
echo "Report: reports/linux-security-audit.txt"
