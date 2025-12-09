#!/usr/bin/env python3
"""
SMB Enumeration Script
This script performs basic SMB enumeration on the target
"""

import socket
import struct

def smb_check(host, port=445):
    """Check SMB service and try to get information"""
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        sock.connect((host, port))
        
        # SMB Negotiate Protocol Request (simplified)
        # This is a basic check to see if SMB responds
        negotiate = b'\x00\x00\x00\x85'  # NetBIOS Session Service header
        negotiate += b'\xff\x53\x4d\x42'  # SMB header "\xffSMB"
        negotiate += b'\x72'  # SMB_COM_NEGOTIATE
        negotiate += b'\x00' * 23  # Flags and other fields
        negotiate += b'\x00\x00'  # Byte count
        
        sock.send(negotiate)
        response = sock.recv(1024)
        sock.close()
        
        if response and b'SMB' in response:
            return True, "SMB service detected"
        else:
            return False, "No SMB response"
            
    except Exception as e:
        return False, f"Error: {str(e)}"

# Target
target = "103.94.188.37"

print("=" * 70)
print(f"SMB Enumeration for {target}")
print("=" * 70)
print()

# Check port 445 (SMB)
print("[*] Checking SMB on port 445...")
result, message = smb_check(target, 445)
print(f"    {message}")

# Check port 139 (NetBIOS)
print("\n[*] Checking NetBIOS on port 139...")
try:
    sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    sock.settimeout(3)
    sock.connect((target, 139))
    print("    NetBIOS port is accessible")
    sock.close()
except Exception as e:
    print(f"    Error: {e}")

print()
print("=" * 70)
print("Recommendations:")
print("  1. Use smbclient to enumerate shares: smbclient -L //{} -N".format(target))
print("  2. Use enum4linux for detailed enumeration: enum4linux {}".format(target))
print("  3. Use nmap SMB scripts: nmap --script smb-enum-shares {}".format(target))
print("=" * 70)
