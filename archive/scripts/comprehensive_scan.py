#!/usr/bin/env python3
import socket
import sys

def scan_port_range(host, start_port, end_port):
    """Scan a range of ports"""
    open_ports = []
    
    print(f"Scanning ports {start_port}-{end_port} on {host}...")
    print("-" * 60)
    
    for port in range(start_port, end_port + 1):
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(0.5)
            result = sock.connect_ex((host, port))
            
            if result == 0:
                print(f"[+] Port {port} is OPEN")
                open_ports.append(port)
                
                # Try to grab banner for open ports
                try:
                    sock.send(b'HEAD / HTTP/1.0\r\n\r\n')
                    banner = sock.recv(1024).decode('utf-8', errors='ignore').strip()
                    if banner:
                        print(f"    Response: {banner[:100]}...")
                except:
                    pass
            
            sock.close()
            
        except KeyboardInterrupt:
            print("\n[!] Scan interrupted")
            sys.exit()
        except:
            pass
    
    return open_ports

# Target
target = "103.94.188.37"

print("=" * 70)
print(f"Comprehensive Port Scan: {target}")
print("=" * 70)
print()

# Scan common web ports
print("[*] Scanning common web ports (80-90, 443, 8000-9000)...")
web_ports = list(range(80, 91)) + [443] + list(range(8000, 9001))
open_web = scan_port_range(target, min(web_ports), max(web_ports))

print()
print("[*] Scanning SSH and other service ports (20-25)...")
service_ports = list(range(20, 26))
open_services = scan_port_range(target, min(service_ports), max(service_ports))

print()
print("=" * 70)
print("SUMMARY")
print("=" * 70)
all_open = list(set(open_web + open_services))
all_open.sort()

if all_open:
    print(f"Total open ports: {len(all_open)}")
    print(f"Open ports: {', '.join(map(str, all_open))}")
else:
    print("No open ports found in scanned ranges")
print("=" * 70)
