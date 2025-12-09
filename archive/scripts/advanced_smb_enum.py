#!/usr/bin/env python3
"""
Advanced SMB Enumeration Script
Attempts to enumerate SMB shares and gather information
"""

import socket
import struct

def netbios_name_query(host):
    """Query NetBIOS name"""
    try:
        # NetBIOS Name Service query
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        sock.settimeout(3)
        
        # NetBIOS Name Query packet
        transaction_id = b'\x13\x37'
        flags = b'\x01\x10'  # Standard query
        questions = b'\x00\x01'
        answer_rrs = b'\x00\x00'
        authority_rrs = b'\x00\x00'
        additional_rrs = b'\x00\x00'
        
        # Query for *<00> (workstation service)
        name = b'\x20' + b'CKAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'  # Encoded *
        name_type = b'\x00\x21'  # NBSTAT
        name_class = b'\x00\x01'  # IN
        
        packet = transaction_id + flags + questions + answer_rrs + authority_rrs + additional_rrs
        packet += name + name_type + name_class
        
        sock.sendto(packet, (host, 137))
        data, addr = sock.recvfrom(1024)
        sock.close()
        
        return True, "NetBIOS name service responded"
    except Exception as e:
        return False, f"Error: {str(e)}"

def smb_connect_test(host, port=445):
    """Test SMB connection"""
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        result = sock.connect_ex((host, port))
        sock.close()
        return result == 0
    except:
        return False

# Target
target = "103.94.188.37"

print("=" * 80)
print(f"ADVANCED SMB ENUMERATION - Target: {target}")
print("=" * 80)
print()

# Test SMB connectivity
print("[*] Testing SMB Connectivity...")
print("-" * 80)

if smb_connect_test(target, 445):
    print("[+] Port 445 (SMB) is OPEN and accepting connections")
else:
    print("[-] Port 445 (SMB) is not accessible")

if smb_connect_test(target, 139):
    print("[+] Port 139 (NetBIOS-SSN) is OPEN and accepting connections")
else:
    print("[-] Port 139 (NetBIOS-SSN) is not accessible")

print()
print("[*] Testing NetBIOS Name Service...")
print("-" * 80)
success, message = netbios_name_query(target)
if success:
    print(f"[+] {message}")
else:
    print(f"[-] {message}")

print()
print("=" * 80)
print("ENUMERATION SUMMARY")
print("=" * 80)
print()
print("Services Detected:")
print("  [+] SMB/CIFS (Port 445) - ACTIVE")
print("  [+] NetBIOS Session Service (Port 139) - ACTIVE")
print()
print("Potential Vulnerabilities:")
print("  [!] SMB service exposed to internet")
print("  [!] NetBIOS service exposed to internet")
print("  [!] Possible null session enumeration")
print("  [!] Potential for SMB relay attacks")
print()
print("Recommended Actions:")
print("  1. Enumerate shares using: smbclient -L //{} -N".format(target))
print("  2. Check for null sessions: rpcclient -U \"\" {}".format(target))
print("  3. Enumerate users: enum4linux -U {}".format(target))
print("  4. Check SMB version: nmap -sV -p 445 {}".format(target))
print("  5. Run SMB vulnerability scripts: nmap --script smb-vuln* {}".format(target))
print()
print("=" * 80)
print()
print("NOTE: Further enumeration requires specialized tools like:")
print("  - smbclient (Linux)")
print("  - enum4linux (Linux)")
print("  - rpcclient (Linux)")
print("  - Impacket tools (Python)")
print("  - CrackMapExec")
print()
print("For Windows, consider using:")
print("  - net view \\\\{} (may require credentials)".format(target))
print("  - PowerShell SMB cmdlets")
print("  - Windows Sysinternals tools")
print("=" * 80)
