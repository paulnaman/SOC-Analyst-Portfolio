# Case #001: AsyncRAT Initial Access & Persistence
**Date:** 2024-10-25 | **Analyst:** Naman Paul | **Severity:** Critical
**MITRE ATT&CK:** T1566.001 (Phishing), T1059.001 (PowerShell), T1053.005 (Scheduled Task)

## 1. Executive Summary
[Provide a 2-3 sentence summary of the incident: Who was targeted, what payload was delivered, and how it was contained.]

## 2. Timeline of Events (UTC)
| Timestamp | Host | Source / Event ID | Action / Description | MITRE Mapping |
| :--- | :--- | :--- | :--- | :--- |
| 2024-10-25T14:02:11Z | WKSTN-01 | Sysmon EID 1 | WINWORD.EXE spawned cmd.exe | T1204.002 |
| 2024-10-25T14:02:15Z | WKSTN-01 | PowerShell EID 4104 | Execution of download cradle (Net.WebClient) | T1059.001 |

## 3. Evidence Acquired
- **EVTX Logs:** Security.evtx, Microsoft-Windows-PowerShell%4Operational.evtx, Sysmon.evtx
- **Network:** PCAP capture showing outbound TLS traffic to known C2 IP.

## 4. Deep Dive Analysis
### 4.1 Initial Access & Execution
- The user opened a weaponized document containing a macro that invoked a PowerShell download cradle.
- Captured via Script Block Logging (Event ID 4104), matching our custom Sigma detection rule powershell_download_cradle.yml.

### 4.2 Persistence Mechanism
- A scheduled task was created under the disguise of a legitimate software updater to maintain persistence across reboots.

## 5. Indicators of Compromise (IOCs)
- **IP Address:** 192.168.1.50 (C2 Server)
- **File Hash (SHA256):** 1b2c3d4e5f6... (Payload)

## 6. Remediation & Prevention
1. Isolated host WKSTN-01 from the network.
2. Blocked malicious C2 IP at the firewall boundary.
3. Deployed Sigma detection rule to alert on similar PowerShell execution chains in the future.
