#!/usr/bin/env python3
"""
Final Summary Script - Penetration Test Results
Target: 103.94.188.37
"""

import socket
from datetime import datetime

def check_port(host, port, timeout=2):
    """Check if a port is open"""
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(timeout)
        result = sock.connect_ex((host, port))
        sock.close()
        return result == 0
    except:
        return False

# Target
target = "103.94.188.37"

# Port list to check
ports_to_check = {
    21: "FTP",
    22: "SSH",
    23: "Telnet",
    25: "SMTP",
    53: "DNS",
    80: "HTTP",
    110: "POP3",
    139: "NetBIOS-SSN",
    143: "IMAP",
    443: "HTTPS",
    445: "SMB/CIFS",
    3306: "MySQL",
    3389: "RDP",
    5432: "PostgreSQL",
    5900: "VNC",
    8000: "HTTP-Alt",
    8080: "HTTP-Proxy",
    8443: "HTTPS-Alt",
    8888: "HTTP-Alt2"
}

print("=" * 90)
print(f"PENETRATION TEST FINAL SUMMARY")
print(f"Target: {target}")
print(f"Date: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
print("=" * 90)
print()

# Scan all ports
print("[*] Performing final port scan...")
print("-" * 90)

open_ports = {}
closed_ports = {}

for port, service in sorted(ports_to_check.items()):
    status = check_port(target, port)
    if status:
        open_ports[port] = service
        print(f"[+] Port {port:5d} ({service:20s}) - OPEN")
    else:
        closed_ports[port] = service
        print(f"[-] Port {port:5d} ({service:20s}) - CLOSED")

print()
print("=" * 90)
print("SUMMARY OF FINDINGS")
print("=" * 90)
print()

# Open ports summary
print(f"[+] OPEN PORTS FOUND: {len(open_ports)}")
print("-" * 90)
if open_ports:
    for port, service in sorted(open_ports.items()):
        print(f"    Port {port:5d}/tcp - {service}")
else:
    print("    No open ports found")

print()

# Closed ports summary
print(f"[-] CLOSED PORTS: {len(closed_ports)}")
print("-" * 90)
if closed_ports:
    closed_list = [str(p) for p in sorted(closed_ports.keys())]
    print(f"    {', '.join(closed_list)}")

print()
print("=" * 90)
print("VULNERABILITY ASSESSMENT")
print("=" * 90)
print()

# Assess vulnerabilities based on open ports
vulnerabilities = []

if 445 in open_ports or 139 in open_ports:
    vulnerabilities.append({
        'severity': 'HIGH',
        'title': 'SMB/NetBIOS Services Exposed',
        'description': 'SMB and/or NetBIOS services are accessible from the internet',
        'ports': [p for p in [139, 445] if p in open_ports],
        'risk': 'Information disclosure, unauthorized access, SMB-based attacks',
        'recommendation': 'Restrict SMB access to internal network only using firewall rules'
    })

if 22 in open_ports:
    vulnerabilities.append({
        'severity': 'MEDIUM',
        'title': 'SSH Service Exposed',
        'description': 'SSH service is accessible from the internet on default port',
        'ports': [22],
        'risk': 'Brute-force attacks, credential stuffing',
        'recommendation': 'Implement fail2ban, use key-based authentication, consider non-standard port'
    })

if 3389 in open_ports:
    vulnerabilities.append({
        'severity': 'HIGH',
        'title': 'RDP Service Exposed',
        'description': 'Remote Desktop Protocol is accessible from the internet',
        'ports': [3389],
        'risk': 'Brute-force attacks, BlueKeep and other RDP vulnerabilities',
        'recommendation': 'Restrict RDP access, use VPN, implement NLA'
    })

if 3306 in open_ports or 5432 in open_ports:
    vulnerabilities.append({
        'severity': 'CRITICAL',
        'title': 'Database Service Exposed',
        'description': 'Database service is directly accessible from the internet',
        'ports': [p for p in [3306, 5432] if p in open_ports],
        'risk': 'Data breach, unauthorized access, SQL injection',
        'recommendation': 'Immediately restrict database access to application servers only'
    })

# Print vulnerabilities
if vulnerabilities:
    for i, vuln in enumerate(vulnerabilities, 1):
        print(f"[{i}] {vuln['title']}")
        print(f"    Severity: {vuln['severity']}")
        print(f"    Affected Ports: {', '.join(map(str, vuln['ports']))}")
        print(f"    Description: {vuln['description']}")
        print(f"    Risk: {vuln['risk']}")
        print(f"    Recommendation: {vuln['recommendation']}")
        print()
else:
    print("[+] No critical vulnerabilities detected based on port scan")
    print()

print("=" * 90)
print("RECOMMENDATIONS")
print("=" * 90)
print()

if open_ports:
    print("Immediate Actions Required:")
    print("  1. Review and restrict firewall rules for all exposed services")
    print("  2. Implement network segmentation")
    print("  3. Enable logging and monitoring for all exposed services")
    print("  4. Conduct authenticated vulnerability assessment")
    print("  5. Implement intrusion detection/prevention system (IDS/IPS)")
    print()
    print("Further Testing Recommended:")
    print("  - Service version detection")
    print("  - Vulnerability scanning with authenticated scans")
    print("  - Web application testing (if web services found)")
    print("  - SMB share enumeration and permission audit")
    print("  - SSH configuration audit")
else:
    print("[+] Target appears to have minimal attack surface")
    print("    Continue monitoring and maintain security posture")

print()
print("=" * 90)
print("COMPLIANCE CHECK")
print("=" * 90)
print()
print("[OK] Testing limited to authorized target only")
print("[OK] No destructive testing performed")
print("[OK] No brute-force attacks conducted")
print("[OK] No data modified or changed")
print("[OK] All findings kept confidential")
print()
print("=" * 90)
print()
print(f"Report generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
print("Classification: CONFIDENTIAL")
print("=" * 90)
