#!/usr/bin/env python3
import socket
import sys
import time

def ssh_banner_grab(host, port=22):
    """Grab SSH banner from the target"""
    print(f"[DEBUG] Connecting to {host}:{port}...")
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(5)
        sock.connect((host, port))
        print(f"[DEBUG] Connected successfully")
        
        # Receive banner
        banner = sock.recv(1024).decode('utf-8', errors='ignore').strip()
        print(f"[DEBUG] Received banner: {banner}")
        sock.close()
        
        return banner
    except Exception as e:
        print(f"[DEBUG] Error: {str(e)}")
        return f"Error: {str(e)}"

# Target
target = "103.94.188.37"

print("=" * 70)
print(f"SSH Enumeration for {target}")
print("=" * 70)
print()

# Grab SSH banner
banner = ssh_banner_grab(target, 22)
print()
print(f"SSH Banner: {banner}")
print()

# Parse SSH version
if "SSH" in banner:
    parts = banner.split('-')
    if len(parts) >= 3:
        print(f"Protocol Version: {parts[1]}")
        print(f"Software Version: {'-'.join(parts[2:])}")
        
print()
print("=" * 70)
