#!/usr/bin/env python3
import socket
import sys
from datetime import datetime

# Target IP
target = "103.94.188.37"

# Common ports to scan
ports = [21, 22, 23, 25, 53, 80, 110, 143, 443, 445, 3306, 3389, 5432, 5900, 8000, 8080, 8443, 8888, 9000]

print("=" * 60)
print(f"Port Scanning Target: {target}")
print(f"Scan started at: {datetime.now()}")
print("=" * 60)

open_ports = []

for port in ports:
    try:
        # Create a socket
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(2)
        
        # Try to connect
        result = sock.connect_ex((target, port))
        
        if result == 0:
            print(f"[+] Port {port} is OPEN")
            open_ports.append(port)
            
            # Try to grab banner
            try:
                sock.send(b'\r\n')
                banner = sock.recv(1024).decode('utf-8', errors='ignore').strip()
                if banner:
                    print(f"    Banner: {banner}")
            except:
                pass
        else:
            print(f"[-] Port {port} is closed")
        
        sock.close()
        
    except socket.gaierror:
        print(f"[!] Hostname could not be resolved")
        sys.exit()
    except socket.error:
        print(f"[!] Could not connect to server")
        sys.exit()
    except KeyboardInterrupt:
        print("\n[!] Scan interrupted by user")
        sys.exit()

print("\n" + "=" * 60)
print(f"Scan completed at: {datetime.now()}")
print(f"Total open ports found: {len(open_ports)}")
if open_ports:
    print(f"Open ports: {', '.join(map(str, open_ports))}")
print("=" * 60)
