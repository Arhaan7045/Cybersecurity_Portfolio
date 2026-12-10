# Linux Commands

A practical reference for Linux commands covered in the cybersecurity learning episodes.

---

# CMD-001 | pwd

**Purpose**

Display the current working directory.

**Syntax**
```bash
pwd
```

**SOC Use**

Verify the current location before viewing, modifying or collecting files.

---

# CMD-002 | ls

**Purpose**

List files and directories.

**Syntax**
```bash
ls
```

**SOC Use**

Discover files and directories during system inspection.

---

# CMD-003 | ls -l

**Purpose**

Display detailed file and directory information, including permissions, owner, group, size and modification time.

**Syntax**
```bash
ls -l
```

**SOC Use**

Inspect permissions and ownership during file-access investigations.

---

# CMD-004 | cd

**Purpose**

Change the current directory.

**Syntax**
```bash
cd <directory>
```

**SOC Use**

Navigate to log locations, configuration directories and evidence folders.

---

# CMD-005 | cd ..

**Purpose**

Move to the parent directory.

**Syntax**
```bash
cd ..
```

**SOC Use**

Move between directory levels while navigating an investigation workspace.

---

# CMD-006 | cd ~

**Purpose**

Move to the current user's home directory.

**Syntax**
```bash
cd ~
```

**SOC Use**

Return to the analyst's home workspace.

---

# CMD-007 | cd /

**Purpose**

Move to the filesystem root directory.

**Syntax**
```bash
cd /
```

**SOC Use**

Begin navigation from the top level of the Linux filesystem.

---

# CMD-008 | mkdir

**Purpose**

Create a directory.

**Syntax**
```bash
mkdir <directory_name>
```

**SOC Use**

Create organised folders for reports, evidence and investigation files.

---

# CMD-009 | touch

**Purpose**

Create an empty file or update its timestamps if it already exists.

**Syntax**
```bash
touch <file_name>
```

**SOC Use**

Create notes or placeholder files for an investigation.

---

# CMD-010 | cp

**Purpose**

Copy files or directories.

**Syntax**
```bash
cp <source> <destination>
```

**SOC Use**

Preserve an original file by making a working copy before analysis.

---

# CMD-011 | mv

**Purpose**

Move or rename files and directories.

**Syntax**
```bash
mv <source> <destination>
```

**SOC Use**

Organise investigation files and rename working copies.

---

# CMD-012 | rm

**Purpose**

Remove files.

**Syntax**
```bash
rm <file_name>
```

**SOC Use**

Remove files only after confirming they are no longer required; deletion can affect evidence.

---

# CMD-013 | rmdir

**Purpose**

Remove an empty directory.

**Syntax**
```bash
rmdir <directory_name>
```

**SOC Use**

Remove empty temporary investigation directories.

---

# CMD-014 | cat

**Purpose**

Display the contents of a file.

**Syntax**
```bash
cat <file>
```

**SOC Use**

Quickly read short configuration files and log files.

---

# CMD-015 | less

**Purpose**

View a text file interactively one screen at a time.

**Syntax**
```bash
less <file>
```

**SOC Use**

Examine large logs without printing the entire file at once. Press q to exit.

---

# CMD-016 | head

**Purpose**

Display the first lines of a file.

**Syntax**
```bash
head <file>
head -n 3 <file>
```

**SOC Use**

Inspect the beginning of a log or text file.

---

# CMD-017 | tail

**Purpose**

Display the last lines of a file.

**Syntax**
```bash
tail <file>
tail -n 20 <file>
```

**SOC Use**

Inspect recent log entries.

---

# CMD-018 | grep

**Purpose**

Search file contents for lines matching a pattern.

**Syntax**
```bash
grep "Failed" /var/log/auth.log
```

**SOC Use**

Filter logs for relevant events or keywords.

**Important**

A matching line is a lead for investigation, not proof of malicious activity.

---

# CMD-019 | chmod

**Purpose**

Change file or directory permissions.

**Syntax**
```bash
chmod 755 <file>
chmod 644 <file>
chmod +x <file>
chmod u+x <file>
chmod g-w <file>
chmod o-x <file>
```

**SOC Use**

Apply least-privilege permissions and prevent unauthorised modification or execution.

---

# CMD-020 | chown

**Purpose**

Change the owner of a file or directory.

**Syntax**
```bash
sudo chown <owner> <file>
```

**SOC Use**

Assign sensitive files to the appropriate owner.

---

# CMD-021 | chgrp

**Purpose**

Change the group ownership of a file or directory.

**Syntax**
```bash
sudo chgrp <group> <file>
```

**SOC Use**

Assign files to the appropriate team group.

---

# CMD-022 | whoami

**Purpose**

Display the current username.

**Syntax**
```bash
whoami
```

**SOC Use**

Confirm which account is executing commands.

---

# CMD-023 | id

**Purpose**

Display the current user's UID, GID and group memberships.

**Syntax**
```bash
id
```

**SOC Use**

Review account identity and group memberships during access investigations.

---

# CMD-024 | groups

**Purpose**

Display the groups that the current user belongs to.

**Syntax**
```bash
groups
```

**SOC Use**

Check group membership when investigating access and permission issues.

---

# CMD-025 | who

**Purpose**

Display users currently logged into the system.

**Syntax**
```bash
who
```

**SOC Use**

Review active login sessions.

---

# CMD-026 | sudo

**Purpose**

Run a permitted command with elevated privileges.

**Syntax**
```bash
sudo <command>
```

**SOC Use**

Perform administrative tasks with controlled privilege elevation.

**Important**

Use elevated privileges only when required and authorised.

---

# CMD-027 | ps

**Purpose**

Display a snapshot of processes associated with the current session.

**Syntax**
```bash
ps
```

**SOC Use**

Inspect processes in the current terminal session.

---

# CMD-028 | ps aux

**Purpose**

Display a detailed snapshot of system processes.

**Syntax**
```bash
ps aux
```

**SOC Use**

Review process owners, IDs, resource use and command names.

---

# CMD-029 | top

**Purpose**

Display a live, updating view of processes and system resource use.

**Syntax**
```bash
top
```

**SOC Use**

Monitor CPU and memory use and identify processes consuming unusual resources. Press q to exit.

---

# CMD-030 | kill

**Purpose**

Send a signal to a process identified by its PID.

**Syntax**
```bash
kill <PID>
```

**SOC Use**

Request process termination when justified during administration or incident response.

**Important**

The default signal is SIGTERM (15), which requests graceful termination.

---

# CMD-031 | killall

**Purpose**

Send a signal to processes matching a name.

**Syntax**
```bash
killall <process_name>
```

**SOC Use**

Terminate processes by name when appropriate.

**Important**

Use carefully because more than one process may match the name.

---

# CMD-032 | systemctl status

**Purpose**

Display the status of a systemd service.

**Syntax**
```bash
systemctl status <service>
```

**SOC Use**

Check whether a service is active and inspect its status information.

---

# CMD-033 | systemctl list-units

**Purpose**

List loaded systemd units; the example filters the list to services.

**Syntax**
```bash
systemctl list-units --type=service
```

**SOC Use**

Review services currently managed by systemd.

---

# CMD-034 | systemctl start

**Purpose**

Start a service immediately.

**Syntax**
```bash
sudo systemctl start <service>
```

**SOC Use**

Start an approved service when required.

---

# CMD-035 | systemctl stop

**Purpose**

Stop a running service.

**Syntax**
```bash
sudo systemctl stop <service>
```

**SOC Use**

Stop a service when a validated operational or security need exists.

**Important**

Stopping a critical service can disrupt the system; investigate before taking action.

---

# CMD-036 | systemctl restart

**Purpose**

Restart a service.

**Syntax**
```bash
sudo systemctl restart <service>
```

**SOC Use**

Apply service restarts after approved configuration changes.

---

# CMD-037 | systemctl enable

**Purpose**

Configure a service to start automatically at boot.

**Syntax**
```bash
sudo systemctl enable <service>
```

**SOC Use**

Review and manage expected boot-time services.

---

# CMD-038 | systemctl disable

**Purpose**

Prevent a service from starting automatically at boot.

**Syntax**
```bash
sudo systemctl disable <service>
```

**SOC Use**

Review and manage unnecessary boot-time services.

**Important**

Disabling a service does not necessarily stop it immediately.

---

# CMD-039 | journalctl

**Purpose**

Display entries from the systemd journal.

**Syntax**
```bash
journalctl
```

**SOC Use**

Review system events during troubleshooting and investigations.

---

# CMD-040 | journalctl -n

**Purpose**

Display the most recent journal entries.

**Syntax**
```bash
journalctl -n 20
```

**SOC Use**

Quickly review recent system activity.

---

# CMD-041 | journalctl -b

**Purpose**

Display journal entries from the current boot.

**Syntax**
```bash
journalctl -b
```

**SOC Use**

Investigate events that occurred during the current system session.

---

# CMD-042 | journalctl -u

**Purpose**

Display journal entries for a specified systemd unit.

**Syntax**
```bash
journalctl -u ssh
```

**SOC Use**

Investigate activity and errors related to a service.

---

# CMD-043 | hostname -I

**Purpose**

Display IP addresses assigned to the machine.

**Syntax**
```bash
hostname -I
```

**SOC Use**

Quickly identify network addresses assigned to the system.

---

# CMD-044 | ip addr

**Purpose**

Display network interfaces and their assigned IP addresses.

**Syntax**
```bash
ip addr
```

**SOC Use**

Inspect network configuration and interface status.

---

# CMD-045 | ip route

**Purpose**

Display the Linux routing table.

**Syntax**
```bash
ip route
```

**SOC Use**

Identify the default gateway and routes used by the system.

---

# CMD-046 | ping

**Purpose**

Test network reachability using ICMP Echo Requests.

**Syntax**
```bash
ping -c 4 1.1.1.1
```

**SOC Use**

Perform basic connectivity checks.

**Important**

A failed ping does not necessarily mean the destination is offline; ICMP may be filtered.

---

# CMD-047 | getent hosts

**Purpose**

Resolve a hostname using the system's configured name-resolution mechanism.

**Syntax**
```bash
getent hosts example.com
```

**SOC Use**

Check how the operating system resolves domain names.

---

# CMD-048 | nslookup

**Purpose**

Query DNS and display resolver responses.

**Syntax**
```bash
nslookup example.com
```

**SOC Use**

Investigate domain-name resolution.

---

# CMD-049 | dig

**Purpose**

Query DNS servers and inspect DNS responses.

**Syntax**
```bash
dig example.com
dig A example.com +short
```

**SOC Use**

Inspect DNS records when investigating domain resolution.

---

# CMD-050 | ss

**Purpose**

Display socket information, including listening TCP and UDP sockets.

**Syntax**
```bash
ss -tuln
sudo ss -tulpn
```

**SOC Use**

Identify listening ports and, when available, associated processes.

---

# CMD-051 | curl

**Purpose**

Transfer data to or from servers using supported protocols such as HTTP and HTTPS.

**Syntax**
```bash
curl -I https://example.com
curl -I --max-time 10 https://example.com
```

**SOC Use**

Inspect HTTP response headers and test web-server communication.

**Important**

-I sends a HEAD request. A server may not support HEAD even when the website is reachable.

---

# CMD-052 | apt update

**Purpose**

Refresh local package information from configured software repositories.

**Syntax**
```bash
sudo apt update
```

**SOC Use**

Refresh package information before checking for available software and security updates.

**Important**

This command does not upgrade installed packages.

---

# CMD-053 | apt upgrade

**Purpose**

Upgrade installed packages to their available newer versions.

**Syntax**
```bash
sudo apt upgrade
```

**SOC Use**

Apply approved software and security updates.

**Important**

Review proposed changes before confirming the upgrade.

---

# CMD-054 | apt search

**Purpose**

Search configured repositories for available software packages.

**Syntax**
```bash
apt search nginx
```

**SOC Use**

Find software packages when investigating or preparing to install applications.

---

# CMD-055 | apt show

**Purpose**

Display detailed information about a software package.

**Syntax**
```bash
apt show nginx
```

**SOC Use**

Inspect package descriptions, versions and dependencies before installation.

---

# CMD-056 | apt install

**Purpose**

Install software packages from configured repositories.

**Syntax**
```bash
sudo apt install nginx
```

**SOC Use**

Install approved software and security tools.

**Important**

Use trusted repositories and review proposed installation changes.

---

# CMD-057 | apt remove

**Purpose**

Remove an installed software package while generally retaining package-managed configuration files.

**Syntax**
```bash
sudo apt remove nginx
```

**SOC Use**

Remove unnecessary or unauthorised software.

**Important**

Review the removal plan because dependent packages may also be affected.

---

# CMD-058 | apt purge

**Purpose**

Remove an installed package along with its package-managed configuration files.

**Syntax**
```bash
sudo apt purge nginx
```

**SOC Use**

Remove unwanted software and its package-managed configuration files.

**Important**

This does not necessarily remove every user-created file associated with the application.

---

# CMD-059 | apt list --installed

**Purpose**

Display packages currently installed on the system.

**Syntax**
```bash
apt list --installed
```

**SOC Use**

Identify installed software during system inventory and security investigations.

---

# CMD-060 | apt list --upgradable

**Purpose**

Display installed packages that have newer versions available.

**Syntax**
```bash
apt list --upgradable
```

**SOC Use**

Identify software that may require updates, including security patches.

**Important**

Refresh package information with sudo apt update first.

---

# CMD-061 | dpkg -l

**Purpose**

List installed packages and their package-management status.

**Syntax**
```bash
dpkg -l
dpkg -l nginx
```

**SOC Use**

Inspect installed software and check whether a particular package is installed.

---

# CMD-062 | apt-cache policy

**Purpose**

Display package version information, including installed and candidate versions and repository sources.

**Syntax**
```bash
apt-cache policy nginx
```

**SOC Use**

Inspect package versions and repository origins during software security investigations.

---

# CMD-063 | apt-get -s

**Purpose**

Simulate package-management operations without applying the changes.

**Syntax**
```bash
sudo apt-get -s install nginx
sudo apt-get -s upgrade
sudo apt-get -s remove nginx
```

**SOC Use**

Preview proposed package changes before applying them to a system.

**Important**

The -s option performs a simulation; it does not apply the requested package changes.

---

# CMD-064 | apt autoremove

**Purpose**

Remove packages that were automatically installed as dependencies and are no longer required.

**Syntax**
```bash
sudo apt autoremove
```

**SOC Use**

Clean up unused dependencies during system maintenance.

**Important**

Review the proposed package removals before confirming.

---

# CMD-065 | find

**Purpose**

Search for files and directories under a specified starting location.

**Syntax**
```bash
find <starting_location>
find /home
```

**SOC Use**

Locate files and directories during system investigations.

---

# CMD-066 | find -name

**Purpose**

Search for files or directories matching a specified filename pattern.

**Syntax**
```bash
find /home -name "report.txt"
find /var/log -name "*.log"
find /home -iname "*.log"
```

**SOC Use**

Locate specific files, log files and potentially suspicious filenames.

**Important**

`-name` is case-sensitive, while `-iname` is case-insensitive.

---

# CMD-067 | find -type

**Purpose**

Search for specific types of filesystem objects.

**Syntax**
```bash
find /home -type f
find /home -type d
```

**SOC Use**

Separate regular files from directories during filesystem investigations.

**Important**

`f` represents regular files and `d` represents directories.

---

# CMD-068 | find -size

**Purpose**

Locate files based on their size.

**Syntax**
```bash
find /home -type f -size +100k
find /home -type f -size -1M
find /home -type f -size +10M
```

**SOC Use**

Identify unusually large or small files that may require further investigation.

**Important**

`+` means larger than the specified size; `-` means smaller. Size suffixes include `c` for bytes, `k` for KiB and `M` for MiB.

---

# CMD-069 | find -mtime / -mmin

**Purpose**

Locate files based on their last modification time.

**Syntax**
```bash
find /home -type f -mtime -7
find /home -type f -mtime +30
find /home -type f -mmin -60
```

**SOC Use**

Identify recently modified files or older files during system investigations.

**Important**

`-mtime` uses 24-hour periods, while `-mmin` uses minutes. These filters identify modification times, not proof of malicious activity.

---

# CMD-070 | grep -i

**Purpose**

Search file contents without distinguishing between uppercase and lowercase letters.

**Syntax**
```bash
grep -i "failed" auth.log
```

**SOC Use**

Find log entries when the same event may appear with different capitalisation.

---

# CMD-071 | grep -r

**Purpose**

Search recursively through files inside a directory and its subdirectories.

**Syntax**
```bash
grep -r "failed" /var/log
```

**SOC Use**

Search multiple log files for relevant events or suspicious patterns.

**Important**

Restrict the search to relevant directories to avoid unnecessary output and permission errors.

---

# CMD-072 | grep -n

**Purpose**

Display matching lines along with their line numbers.

**Syntax**
```bash
grep -n "failed" auth.log
```

**SOC Use**

Locate relevant events within large log files.

---

# CMD-073 | grep -c

**Purpose**

Count the number of lines matching a specified pattern.

**Syntax**
```bash
grep -c "failed" auth.log
```

**SOC Use**

Quickly count matching log lines during an investigation.

**Important**

Counts matching lines, not necessarily individual occurrences within those lines.

---

# CMD-074 | grep -v

**Purpose**

Display lines that do not match the specified pattern.

**Syntax**
```bash
grep -v "INFO" auth.log
```

**SOC Use**

Filter out routine log entries to examine other events.

---

# CMD-075 | grep -E

**Purpose**

Search using extended regular expressions, including alternatives and more advanced patterns.

**Syntax**
```bash
grep -E "FAILED|DENIED" auth.log
grep -Ein "failed|denied" auth.log
```

**SOC Use**

Search for multiple event patterns in logs using a single command.

**Important**

The `|` operator represents OR in this regular expression.

---

# CMD-076 | find -exec

**Purpose**

Execute another command on files or directories returned by `find`.

**Syntax**
```bash
find /var/log -type f -name "*.log" -exec ls -l {} \;
```

**SOC Use**

Perform additional inspection or processing on files discovered during an investigation.

**Important**

`{}` represents the current result, and `\;` terminates the executed command.

---

# CMD-077 | find -exec grep

**Purpose**

Locate matching files with `find` and search their contents using `grep`.

**Syntax**
```bash
find /var/log -type f -name "*.log" -exec grep -Hni "failed" {} \;

find /var/log -type f -name "*.log" -exec grep -Hni "failed" {} +
```

**SOC Use**

Search multiple log files for suspicious patterns while displaying filenames and line numbers.

**Important**

`\;` executes the command separately for each result. `+` passes multiple results together in batches, reducing the number of command executions.

---

# CMD-078 | tar -cf

**Purpose**

Create an uncompressed TAR archive containing files or directories.

**Syntax**
```bash
tar -cf evidence.tar evidence/
```

**SOC Use**

Package multiple investigation files into a single archive while preserving their directory structure.

**Important**

TAR archives files but does not compress them unless a compression option is used.

---

# CMD-079 | tar -czf

**Purpose**

Create a TAR archive and compress it using Gzip.

**Syntax**
```bash
tar -czf evidence.tar.gz evidence/
```

**SOC Use**

Package and compress investigation evidence for storage or transfer.

**Important**

`-c` creates the archive, `-z` enables Gzip compression and `-f` specifies the archive filename.

---

# CMD-080 | tar -tzf

**Purpose**

List the contents of a Gzip-compressed TAR archive without extracting it.

**Syntax**
```bash
tar -tzf evidence.tar.gz
tar -tvzf evidence.tar.gz
```

**SOC Use**

Inspect archive contents, filenames and file metadata before extraction.

**Important**

`-t` lists contents and `-v` displays a more detailed listing.

---

# CMD-081 | tar -xzf

**Purpose**

Extract files from a Gzip-compressed TAR archive.

**Syntax**
```bash
tar -xzf evidence.tar.gz
tar -xzf evidence.tar.gz -C /home/user/restore/
```

**SOC Use**

Extract archived investigation files into a designated working directory.

**Important**

Inspect unfamiliar archive contents before extraction. Avoid unnecessary administrator privileges.

---

# CMD-082 | gzip

**Purpose**

Compress individual files using the Gzip compression format.

**Syntax**
```bash
gzip notes.txt
gzip -k notes.txt
```

**SOC Use**

Compress individual logs and files to reduce storage requirements.

**Important**

Gzip normally removes the original after successful compression. The `-k` option keeps the original file.

---

# CMD-083 | gunzip

**Purpose**

Decompress files compressed using Gzip.

**Syntax**
```bash
gunzip notes.txt.gz
gunzip -k notes.txt.gz
gunzip -c notes.txt.gz
```

**SOC Use**

Restore compressed log files and evidence for inspection.

**Important**

`-k` keeps the compressed original. `-c` sends decompressed data to standard output.

---

# CMD-084 | file

**Purpose**

Identify the type of a file by examining its contents.

**Syntax**
```bash
file evidence.dat
file archive.tar.gz
```

**SOC Use**

Identify potentially suspicious files and verify whether their actual type matches their filename extension.

**Important**

A filename extension alone does not establish the actual file type.

---

# CMD-085 | sha256sum

**Purpose**

Calculate or verify SHA-256 checksums for files.

**Syntax**
```bash
sha256sum evidence.tar.gz
sha256sum evidence.tar.gz > evidence.tar.gz.sha256
sha256sum -c evidence.tar.gz.sha256
```

**SOC Use**

Verify file integrity when storing, transferring or analysing investigation evidence.

**Important**

A matching hash supports integrity against a trusted reference. It does not prove that a file is safe or authentic.

---

# CMD-086 | du -sh

**Purpose**

Display the total disk usage of a file or directory in human-readable format.

**Syntax**
```bash
du -sh evidence/
```

**SOC Use**

Check storage usage before archiving, transferring or extracting investigation data.

**Important**

`-s` displays a summary and `-h` uses human-readable units.

---

# CMD-087 | mktemp -d

**Purpose**

Create a uniquely named temporary directory.

**Syntax**
```bash
mktemp -d
mktemp -d /tmp/extracted.XXXXXX
```

**SOC Use**

Create a separate working directory for safely inspecting and extracting unfamiliar files.

**Important**

A separate directory helps organise extracted contents but is not a replacement for a security sandbox.

---

# CMD-088 | ssh

**Purpose**

Establish an encrypted remote connection to another computer using the SSH protocol.

**Syntax**
```bash
ssh username@hostname
ssh -p 2222 username@hostname
ssh -v username@hostname
```

**SOC Use**

Securely access remote Linux servers, investigate system activity and perform authorised administrative tasks.

**Important**

SSH normally uses TCP port 22. Verify the server's host-key fingerprint when establishing trust with a new server.

---

# CMD-089 | ssh-keygen

**Purpose**

Generate and manage SSH authentication keys and inspect public-key fingerprints.

**Syntax**
```bash
ssh-keygen -t ed25519
ssh-keygen -lf ~/.ssh/id_ed25519.pub
```

**SOC Use**

Generate cryptographic key pairs for secure remote authentication and verify SSH key fingerprints.

**Important**

Keep private keys secret and protect them with a strong passphrase. Share only the public key.

---

# CMD-090 | ssh-copy-id

**Purpose**

Install a client's public SSH key into a remote user's authorized_keys file.

**Syntax**
```bash
ssh-copy-id username@hostname
```

**SOC Use**

Configure public-key authentication for secure remote administration.

**Important**

This utility is generally used from Linux or Unix-like SSH clients. Windows OpenSSH does not normally include it by default.

---

# CMD-091 | scp

**Purpose**

Securely copy files between local and remote computers over SSH.

**Syntax**
```bash
scp report.txt username@hostname:/home/username/
scp username@hostname:/home/username/report.txt .
```

**SOC Use**

Transfer investigation reports, logs and other authorised files between systems.

**Important**

Verify the destination and permissions before transferring sensitive evidence.

---

# CMD-092 | sftp

**Purpose**

Establish an interactive file-transfer session using the SSH File Transfer Protocol.

**Syntax**
```bash
sftp username@hostname
```

**Common SFTP Operations**
```text
ls
pwd
cd
get report.txt
put notes.txt
exit
```

**SOC Use**

Securely upload, download and manage investigation files on remote systems.

**Important**

SFTP transfers files over SSH and is different from traditional FTP.

---

# CMD-093 | sshd -t

**Purpose**

Test the SSH server configuration for syntax errors.

**Syntax**
```bash
sudo sshd -t
```

**SOC Use**

Validate SSH server configuration before applying changes.

**Important**

A successful check normally produces no output. Validate the configuration before restarting or reloading SSH to reduce the risk of losing remote access.

---

# CMD-094 | printf

**Purpose**

Display formatted text, variable values, counters and investigation results in the terminal.

**Syntax**
```bash
printf 'Case ID: %s\n' "$CASE_ID"
printf 'Server: %s\n' "$SERVER"
printf 'Failed attempts: %s\n' "$FAILED_COUNT"
```

**SOC Use**

Display readable incident summaries, investigation results, log counts and status messages in Linux administration and security workflows.

**Important**

`%s` represents a string, `%d` represents an integer and `\n` creates a new line. `printf` is a Bash built-in in Bash environments.

---

# CMD-095 | export

**Purpose**

Make a shell variable available to child processes started by the current shell.

**Syntax**
```bash
CASE_ID="FT-2026-016"
export CASE_ID

bash -c 'printf "Case ID: %s\n" "$CASE_ID"'
```

**SOC Use**

Pass configuration values, case identifiers and other non-secret environment settings to child processes and supporting tools.

**Important**

Exported variables are inherited by child processes. Do not casually expose passwords, API keys or tokens through environment variables.

---

# CMD-096 | grep -q

**Purpose**

Search for a matching pattern without printing matching lines. The command's exit status indicates whether a match was found.

**Syntax**
```bash
grep -q "Failed password" "$LOG_FILE"

if grep -q "Accepted publickey" "$LOG_FILE"; then
    printf 'Successful public-key login record found.\n'
fi
```

**SOC Use**

Check whether authentication events, indicators or other known patterns exist in log files before triggering the next investigation step.

**Important**

Exit status `0` means a match was found, `1` means no match was found, and `2` normally indicates a grep error. Capture `$?` immediately when checking the status directly.

---

# CMD-097 | exit

**Purpose**

Terminate the current shell or script and return an exit status to the parent process.

**Syntax**
```bash
exit 0
exit 1
```

**SOC Use**

Allow scripts and automated workflows to communicate whether an operation completed successfully or returned an unsuccessful status.

**Important**

`exit 0` conventionally indicates success. A non-zero value indicates an unsuccessful result or error. Do not execute `exit` directly in your interactive terminal unless you intend to close that shell session.

---

# CMD-098 | bash -c

**Purpose**

Start a Bash process and execute commands supplied as a string.

**Syntax**
```bash
bash -c 'printf "Hello from child Bash\n"'
bash -c 'exit 7'
```

**SOC Use**

Run a controlled command in a child Bash process, test process behaviour and examine how exit statuses are returned to the calling shell.

**Important**

The exit status of the child Bash process becomes the status returned to the parent shell. Use this carefully when commands are constructed from external input.

---

# CMD-099 | bash -n

**Purpose**

Check a Bash script for syntax errors without executing its commands.

**Syntax**
```bash
bash -n script.sh
bash -n ssh_failed_login_analyzer.sh
```

**SOC Use**

Validate the syntax of security scripts before executing them during investigations or routine administrative tasks.

**Important**

No output normally indicates that no syntax error was detected. This check does not prove that the script's logic or results are correct.

---

# CMD-100 | bash script.sh

**Purpose**

Execute a Bash script by passing its filename and arguments to the Bash interpreter.

**Syntax**
```bash
bash script.sh
bash ssh_failed_login_analyzer.sh auth.log 3
```

**SOC Use**

Run reusable security tools that process log files, validate inputs, inspect evidence or automate repeatable investigation tasks.

**Important**

Arguments supplied after the script filename are accessible through positional parameters such as `$1` and `$2`. Running a script through `bash` does not require the file to have its executable permission bit set.

---

# CMD-101 | bash -x

**Purpose**

Execute a Bash script with tracing enabled so that commands are displayed as Bash processes them.

**Syntax**
```bash
bash -x script.sh
bash -x ssh_failed_login_analyzer.sh auth.log 3
```

**SOC Use**

Debug security scripts, trace execution flow and identify where a script's behaviour differs from expectations.

**Important**

Trace output can expose file paths, variable values and other sensitive information. Review it before sharing or publishing debugging evidence.

---

# CMD-102 | python3 -m http.server

**Purpose**

Start a basic HTTP server using Python's built-in http.server module to serve files from the current directory.

**Syntax**
```bash
python3 -m http.server 8000 --bind 127.0.0.1
python3 -m http.server 8000 --bind 192.168.56.101
```

**SOC Use**

Create a temporary web service in a controlled lab to understand client-server communication, test connectivity and observe incoming HTTP requests.

**Important**

The server provides basic file serving and is not intended for production use. It serves files from the current working directory. Use a dedicated folder containing non-sensitive files and bind only to the required trusted lab interface. Do not expose it to untrusted networks.

---

# CMD-103 | curl -v

**Purpose**

Make a request to a server while displaying verbose connection information, request details and response information.

**Syntax**
```bash
curl -v http://127.0.0.1:8000/
curl -v http://192.168.56.101:8000/
```

**SOC Use**

Troubleshoot client-server connectivity and inspect how a client communicates with a web service, including visible request and response information.

**Important**

Verbose output may reveal headers, cookies, credentials or other sensitive information. Review output before sharing it. Use only appropriate test data when inspecting unencrypted HTTP traffic.

---

# CMD-104 | ip -br addr

**Purpose**

Display network interfaces and their assigned addresses in a compact, brief format.

**Syntax**
```bash
ip -br addr
```

**SOC Use**

Quickly identify active network interfaces and their IP addresses during connectivity troubleshooting and network investigations.

**Important**

The brief format makes the output easier to read but does not replace detailed interface inspection when troubleshooting complex network configuration.
