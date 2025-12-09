#!/usr/bin/env python3
import socket
import sys

def ssh_banner_grab(host, port=22):
    """Grab SSH banner from the target"""
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        sock.connect((host, port))
        
        # Receive banner
        banner = sock.recv(1024).decode('utf-8', errors='ignore').strip()
        sock.close()
        
        return banner
    except Exception as e:
        return f"Error: {str(e)}"

def check_port(host, port):
    """Check if a port is open"""
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(2)
        result = sock.connect_ex((host, port))
        sock.close()
        return result == 0
    except:
        return False

# Target
target = "103.94.188.37"

print("=" * 70)
print(f"SSH Enumeration for {target}")
print("=" * 70)

# Check SSH port
if check_port(target, 22):
    print("[+] Port 22 (SSH) is OPEN")
    print("\n[*] Attempting to grab SSH banner...")
    banner = ssh_banner_grab(target, 22)
    print(f"[+] SSH Banner: {banner}")
    
    # Parse SSH version
    if "SSH" in banner:
        parts = banner.split('-')
        if len(parts) >= 3:
            print(f"    - Protocol Version: {parts[1]}")
            print(f"    - Software Version: {'-'.join(parts[2:])}")
else:
    print("[-] Port 22 (SSH) is closed")

print("\n[*] Checking other common ports...")
common_ports = {
    80: "HTTP",
    443: "HTTPS",
    8080: "HTTP-Alt",
    8000: "HTTP-Alt2",
    3000: "Node.js/React",
    5000: "Flask/Python",
    8888: "HTTP-Alt3"
}

open_services = []
for port, service in common_ports.items():
    if check_port(target, port):
        print(f"[+] Port {port} ({service}) is OPEN")
        open_services.append((port, service))
    else:
        print(f"[-] Port {port} ({service}) is closed")

print("\n" + "=" * 70)
print("Summary:")
print(f"  - SSH Service: Available on port 22")
if open_services:
    print(f"  - Additional services found: {len(open_services)}")
    for port, service in open_services:
        print(f"    * {service} on port {port}")
else:
    print(f"  - No additional web services found")
print("=" * 70)
