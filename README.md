
# Project 02 – Linux Fundamentals & Security Auditing

## Project Overview

This hands-on project demonstrates foundational Linux administration,
command-line operations, system monitoring, security auditing, and
Bash scripting using Ubuntu on Windows Subsystem for Linux 2 (WSL2).

The project simulates basic responsibilities performed by IT support
technicians, Linux administrators, and cybersecurity analysts.

The primary deliverable is a Bash script that automates the collection
of system information, resource usage, user privileges, file
permissions, failed systemd units, and installed tool versions.

## Project Objectives

- Configure and verify a Linux environment using WSL2.
- Navigate the Linux filesystem using command-line tools.
- Create, organize, and back up files.
- Configure and verify Linux file permissions.
- Manage software packages and system updates.
- Monitor system resources and running processes.
- Inspect Linux services and system logs.
- Review user privileges and authentication activity.
- Develop and execute a Bash security audit script.
- Document technical findings and security considerations.

## Lab Environment

| Component | Configuration |
|---|---|
| Host Operating System | Windows 11 |
| Linux Distribution | Ubuntu 26.04.1 LTS |
| Virtualization Environment | WSL2 |
| Architecture | x86_64 |
| Processor | AMD Ryzen 5 5600X3D |
| Logical CPUs | 12 |
| Host RAM | 32 GB |
| Linux Memory | Approximately 15 GiB |
| Shell | Bash |
| Code Editor | Visual Studio Code |

## Tools and Technologies

- Ubuntu Linux
- Windows Subsystem for Linux 2
- Bash
- APT package manager
- systemd and systemctl
- journalctl
- htop
- tree
- curl
- Windows PowerShell
- Visual Studio Code

## 1. Linux Environment Setup

Verified that Ubuntu was running under WSL2 and collected
operating system, kernel, and architecture information.

### Commands Used

- `wsl --list --verbose`
- `cat /etc/os-release`
- `uname -r`
- `uname -m`

### Evidence

![WSL Installation](Screenshots/01-wsl-installation.png)

[Linux System Information](Screenshots/02-linux-system-information.png)

## 2. Linux Navigation and File Management

Practiced navigating directories, creating files, organizing
a lab workspace, and maintaining backup copies.

### Commands Used

- `pwd`
- `ls`
- `cd`
- `mkdir`
- `touch`
- `cp`
- `cat`
- `echo`

Verified that the original notes file and its backup contained
matching information.

### Evidence

[Linux Navigation](Screenshots/03-linux-navigation.png)

[File Management](Screenshots/04-file-management.png)

## 3. File Permissions and Bash Scripting

Configured restrictive file permissions to demonstrate
the principle of least privilege.

| File | Permission | Purpose |
|---|---|---|
| confidential.txt | 600 | Owner read and write only |
| hello.sh | 700 | Owner read, write, and execute only |

Created and successfully executed a basic Bash script.

### Commands Used

- `chmod 600 confidential.txt`
- `chmod 700 hello.sh`
- `ls -l`
- `stat`
- `./hello.sh`

### Evidence

![File Permissions](Screenshots/05-file-permissions.png)

[Bash Script](Screenshots/06-bash-script.png)

## 4. Package Management

Used the APT package manager to check for updates,
review available upgrades, and install administrative tools.

### Commands Used

- `sudo apt update`
- `sudo apt upgrade`
- `sudo apt install tree htop curl`

Verified the installation of tree, htop, and curl
using their version commands.

### Evidence

[Package Upgrade](Screenshots/07-package-upgrade.png)

[Installed Tools](Screenshots/08-installed-tools.png)

## 5. System Resource Monitoring

Monitored CPU activity, memory utilization, disk usage,
system uptime, and running processes.

### Commands Used

- `htop`
- `free -h`
- `df -h /`
- `uptime`
- `lscpu`

### Evidence

![System Monitoring](Screenshots/09-htop-monitoring.png)

[System Resources](Screenshots/10-system-resources.png)

## 6. Process and Service Management

Created a temporary background process, identified its
job number, terminated it, and verified its removal.

Reviewed running Linux services and checked for failed
systemd units.

### Commands Used

- `sleep 300 &`
- `jobs -l`
- `kill %1`
- `systemctl list-units --type=service --state=running --no-pager`
- `systemctl --failed --no-pager`

### Findings

- Successfully terminated the temporary background process.
- Identified 13 running services during the manual inspection.
- No failed systemd units were reported at the time of inspection.

### Evidence

[Process Management](Screenshots/11-process-management.png)

[Linux Services](Screenshots/12-linux-services.png)

## 7. System Logs and Security Monitoring

Reviewed system journal entries, warning messages,
and sudo authentication activity.

### Commands Used

- `sudo journalctl -n 20 --no-pager`
- `sudo journalctl -p warning -n 20 --no-pager`
- `sudo journalctl _COMM=sudo -n 20 --no-pager`

### Findings

- Observed sudo session activity.
- Identified WSL-related warnings and errors.
- Reviewed kernel and service messages.
- Practiced distinguishing informational messages
  from warnings and errors.

The observed warnings were documented but were not
fully investigated or remediated. Their presence alone
does not establish a security compromise.

### Evidence

[System Logs](Screenshots/13-system-logs.png)

[Security Warnings](Screenshots/14-security-warnings.png)

[Authentication Logs](Screenshots/15-authentication-logs.png)

## 8. User Privileges and Permission Auditing

Reviewed user identity, group membership,
administrative privileges, and file access permissions.

### Commands Used

- `whoami`
- `id`
- `getent group sudo`
- `sudo -l`
- `ls -l`
- `stat -c '%a %A %n' confidential.txt hello.sh`

### Findings

- User ID: 1000
- Group ID: 1000
- Sudo group membership: Yes
- Confidential file permissions: 600
- Bash script permissions: 700

### Evidence

[User Privileges](Screenshots/16-user-privileges.png)

![Permission Audit](Screenshots/17-permission-audit.png)

## 9. Automated Linux System and Security Audit

Developed a Bash script that automates the collection
of nine categories of system and security information.

### Audit Categories

1. Operating system information
2. CPU information
3. Memory usage
4. Disk usage
5. System uptime
6. User privileges
7. File permissions
8. Failed systemd units
9. Installed tool versions

### Bash Concepts Practiced

- Variables
- Command substitution
- Conditional statements
- For loops
- File existence checks
- Output redirection
- Report generation
- Script syntax validation

### Script and Report

- [Linux Security Audit Script](scripts/linux-security-audit.sh)
- [Generated Security Audit Report](reports/linux-security-audit.txt)

### Evidence

[Security Audit Script – Part 1](Screenshots/18a-security-audit.png)

[Security Audit Script – Part 2](Screenshots/18b-security-audit-script.png)

![Script Execution](Screenshots/19-script-execution.png)

## 10. Security Audit Results

| Audit Category | Observed Result |
|---|---|
| Operating System | Ubuntu 26.04.1 LTS |
| Environment | WSL2 |
| Logical CPUs | 12 |
| Linux Memory | 15 GiB |
| Available Memory | Approximately 14 GiB |
| Swap Usage | 0 bytes |
| Linux Filesystem Utilization | 1% |
| System Load Average | 0.06, 0.02, 0.00 |
| User ID | 1000 |
| Group ID | 1000 |
| Sudo Membership | Yes |
| Confidential File Permissions | 600 |
| Bash Script Permissions | 700 |
| Failed systemd Units | 0 |
| Installed Tools | tree, htop, curl |

The audit script passed Bash syntax validation,
executed successfully, and generated a readable report.

These results represent a point-in-time assessment
of the Linux lab environment.

### Evidence

![System Audit Report](Screenshots/20-system-audit-report.png)

![Security Audit Report](Screenshots/21-security-audit-report.png)

## Troubleshooting Experience

During the project, I practiced identifying and correcting
common command-line errors, including:

- Incorrect command spelling.
- Unclosed quotation marks in Bash commands.
- Running Windows-specific commands from the Linux shell.
- Verifying script syntax before execution.
- Confirming successful file transfers between Linux and Windows.

These exercises reinforced the importance of reading error
messages, understanding the execution environment, and
validating results after making corrections.

## Repository Structure

    02-Linux-Fundamentals/
    ├── backups/
    │   └── notes-backup.txt
    ├── documents/
    │   ├── hello.sh
    │   └── linux-notes.txt
    ├── reports/
    │   └── linux-security-audit.txt
    ├── Screenshots/
    │   └── 22 documented screenshots
    ├── scripts/
    │   └── linux-security-audit.sh
    └── README.md

## Reproducing the Audit

The audit script was designed for an Ubuntu Linux
environment with Bash and systemd available.

The original lab used the following directory structure:

    ~/linux-lab/
    ├── documents/
    ├── reports/
    └── scripts/

The script expects confidential.txt and hello.sh
inside the documents directory.

Create a harmless sample confidential.txt file rather
than using real confidential information. Apply permissions
600 and 700 to the respective test files.

Install the required tools:

    sudo apt update
    sudo apt install tree htop curl

From the original Linux lab scripts directory, run:

    chmod 700 linux-security-audit.sh
    bash -n linux-security-audit.sh
    ./linux-security-audit.sh

View the generated report:

    cat ~/linux-lab/reports/linux-security-audit.txt

## Security and Privacy Considerations

- Applied the principle of least privilege.
- Restricted access to a simulated confidential file.
- Reviewed administrative group membership.
- Inspected authentication-related journal entries.
- Excluded the simulated confidential file from the repository.
- Used a personal lab environment for authorized testing.
- Reviewed project evidence for sensitive information.

This project is a foundational system and security audit,
not a comprehensive vulnerability assessment, penetration
test, or certification of system security.

## Skills Demonstrated

### IT Support and System Administration

- Linux command-line operations
- Filesystem navigation
- File and directory management
- Software package management
- System resource monitoring
- Process and service management
- Technical troubleshooting
- Technical documentation

### Cybersecurity

- Linux file permission auditing
- Principle of least privilege
- Administrative privilege review
- Authentication log analysis
- Security event awareness
- Basic system security auditing
- Sensitive information handling

### Automation

- Bash scripting
- Conditional logic
- Loop structures
- Automated information collection
- Script validation
- Report generation

## Lessons Learned

This project strengthened my understanding of Linux
administration and how operating system fundamentals
relate to cybersecurity.

I learned how to monitor system health, inspect
administrative privileges, configure file permissions,
review logs, and automate repetitive administrative tasks.

I also gained practical experience troubleshooting
command-line errors and documenting technical results.

## Project Status

- Linux lab configuration: Complete
- Administrative exercises: Complete
- Security auditing exercises: Complete
- Bash automation: Complete
- Audit report generation: Complete
- Screenshot documentation: Complete

## Disclaimer

This project was conducted in a personal, authorized
learning environment for educational and professional
portfolio development purposes.
