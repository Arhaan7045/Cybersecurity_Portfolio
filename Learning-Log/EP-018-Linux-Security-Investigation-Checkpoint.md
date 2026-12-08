EP-018

*Date:* 6 December 2026
*Topic:* Linux Security Investigation Checkpoint

*Topics learned:*
- Combining Linux identity, permissions, process, service, network and log investigation skills.
- Establishing host identity and the context of a security investigation.
- Reviewing user privileges, SSH directory permissions and service state.
- Inspecting running processes, network interfaces, routes and listening ports.
- Reviewing SSH authentication records for failed and successful login events.
- Running a Bash log analyser to group failed authentication records by source IP.
- Correlating authentication events and identifying evidence requiring further investigation.
- Preserving sample-log integrity using SHA-256 checksums.
- Writing an evidence-based investigation report.
- Explaining investigation limitations and distinguishing suspicious activity from confirmed compromise.
- **Linux commands learned:** No new command entries; reused `date`, `hostname`, `whoami`, `id`, `groups`, `ls`, `ps`, `systemctl`, `ip`, `ss`, `journalctl`, `tail`, `grep`, `bash`, `sha256sum`.

*Cybersecurity lesson:* A Linux security investigation requires evidence from multiple areas of the system. Authentication alerts should be correlated with host, account, process and network information before drawing conclusions.

*Key takeaway:* Investigate systematically, preserve evidence, correlate related events and never claim compromise without sufficient supporting evidence.
