#!/usr/bin/env python3
"""
Comprehensive Port Analysis Script
Analyzes all discovered ports including filtered ones
"""

import socket
import sys
from datetime import datetime

def analyze_port(host, port, service_name):
    """Comprehensive port analysis"""
    results = {
        'port': port,
        'service': service_name,
        'state': 'unknown',
        'banner': None,
        'response': None
    }
    
    try:
        # TCP Connection Test
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(3)
        result = sock.connect_ex((host, port))
        
        if result == 0:
            results['state'] = 'open'
            
            # Try to grab banner
            try:
                sock.send(b'HEAD / HTTP/1.0\r\n\r\n')
                banner = sock.recv(1024).decode('utf-8', errors='ignore').strip()
                if banner:
                    results['banner'] = banner[:200]
            except:
                pass
                
            # Try different probes based on service
            if port == 35000:
                try:
                    sock.send(b'GET / HTTP/1.1\r\nHost: ' + host.encode() + b'\r\n\r\n')
                    response = sock.recv(2048).decode('utf-8', errors='ignore')
                    results['response'] = response[:500]
                except:
                    pass
        else:
            results['state'] = 'closed/filtered'
            
        sock.close()
        
    except socket.timeout:
        results['state'] = 'filtered (timeout)'
    except socket.error as e:
        results['state'] = f'filtered ({str(e)})'
    except Exception as e:
        results['state'] = f'error ({str(e)})'
    
    return results

# Target and ports from manual scan
target = "103.94.188.37"
ports_to_analyze = {
    22: "SSH (OpenSSH 8.9p1)",
    53: "DNS (filtered)",
    139: "NetBIOS-SSN",
    445: "SMB/Microsoft-DS",
    515: "Printer (filtered)",
    35000: "HTTP (Gunicorn)"
}

print("=" * 80)
print(f"COMPREHENSIVE PORT ANALYSIS")
print(f"Target: {target}")
print(f"Timestamp: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
print("=" * 80)
print()

all_results = []

for port, service in sorted(ports_to_analyze.items()):
    print(f"[*] Analyzing Port {port} ({service})...")
    print("-" * 80)
    
    result = analyze_port(target, port, service)
    all_results.append(result)
    
    print(f"    Port: {result['port']}")
    print(f"    Service: {result['service']}")
    print(f"    State: {result['state']}")
    
    if result['banner']:
        print(f"    Banner: {result['banner'][:100]}...")
    
    if result['response']:
        print(f"    Response Preview:")
        for line in result['response'].split('\n')[:5]:
            print(f"      {line}")
    
    print()

print("=" * 80)
print("SUMMARY")
print("=" * 80)
print()

open_ports = [r for r in all_results if r['state'] == 'open']
filtered_ports = [r for r in all_results if 'filtered' in r['state']]

print(f"Open Ports: {len(open_ports)}")
for r in open_ports:
    print(f"  - Port {r['port']}: {r['service']}")

print()
print(f"Filtered Ports: {len(filtered_ports)}")
for r in filtered_ports:
    print(f"  - Port {r['port']}: {r['service']} [{r['state']}]")

print()
print("=" * 80)
