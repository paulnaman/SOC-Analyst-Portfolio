#!/usr/bin/env python3
"""
Simple log parser utility for parsing JSON/EVTX security event exports.
Author: Naman Paul
"""

import json
import sys

def parse_security_log(file_path):
    print(f"[-] Loading security log file: {file_path}")
    try:
        with open(file_path, 'r') as f:
            data = json.loadf(f)
            print(f"[+] Successfully loaded {len(data)} log entries.")
            # Placeholder logic for filtering suspicious events
            suspicious_events = [entry for entry in data if entry.get("EventID") == 4104]
            print(f"[!] Found {len(suspicious_events)} PowerShell Script Block events (EID 4104).")
    except Exception as e:
        print(f"[x] Error parsing log file: {e}")

if __name__ == "__main__":
    print("SOC Analyst Log Parser Utility Initialized.")
    # Example usage stub
    # parse_security_log("sample_logs.json")
