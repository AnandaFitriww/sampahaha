┌──(Persephone㉿zl0nm)-[~]
└─$ nmap -sn 103.94.188.37
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 17:48 WIB
Nmap scan report for 103.94.188.37
Host is up (0.010s latency).
Nmap done: 1 IP address (1 host up) scanned in 0.31 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ ping -c 4 103.94.188.37
PING 103.94.188.37 (103.94.188.37) 56(84) bytes of data.
64 bytes from 103.94.188.37: icmp_seq=1 ttl=59 time=10.5 ms
64 bytes from 103.94.188.37: icmp_seq=2 ttl=59 time=10.8 ms
64 bytes from 103.94.188.37: icmp_seq=3 ttl=59 time=10.0 ms
^C
--- 103.94.188.37 ping statistics ---
3 packets transmitted, 3 received, 0% packet loss, time 2005ms
rtt min/avg/max/mdev = 10.038/10.448/10.798/0.313 ms

┌──(Persephone㉿zl0nm)-[~]
└─$ l
┌──(Persephone㉿zl0nm)-[~]
└─$ rustscan -a 103.94.188.37 --ulimit 5000
.----. .-. .-. .----..---.  .----. .---.   .--.  .-. .-.
| {}  }| { } |{ {__ {_   _}{ {__  /  ___} / {} \ |  `| |
| .-. \| {_} |.-._} } | |  .-._} }\     }/  /\  \| |\  |
`-' `-'`-----'`----'  `-'  `----'  `---' `-'  `-'`-' `-'
The Modern Day Port Scanner.
________________________________________
: http://discord.skerritt.blog         :
: https://github.com/RustScan/RustScan :
 --------------------------------------
Breaking and entering... into the world of open ports.

[~] The config file is expected to be at "/home/Persephone/.rustscan.toml"
[~] Automatically increasing ulimit value to 5000.
Open 103.94.188.37:22
Open 103.94.188.37:139
Open 103.94.188.37:445
Open 103.94.188.37:35000
[~] Starting Script(s)
[~] Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 17:49 WIB
Initiating Ping Scan at 17:49
Scanning 103.94.188.37 [4 ports]
Completed Ping Scan at 17:49, 0.02s elapsed (1 total hosts)
Initiating Parallel DNS resolution of 1 host. at 17:49
Completed Parallel DNS resolution of 1 host. at 17:49, 0.01s elapsed
DNS resolution of 1 IPs took 0.01s. Mode: Async [#: 1, OK: 0, NX: 1, DR: 0, SF: 0, TR: 1, CN: 0]
Initiating SYN Stealth Scan at 17:49
Scanning 103.94.188.37 [4 ports]
Discovered open port 445/tcp on 103.94.188.37
Discovered open port 22/tcp on 103.94.188.37
Discovered open port 35000/tcp on 103.94.188.37
Discovered open port 139/tcp on 103.94.188.37
Completed SYN Stealth Scan at 17:49, 0.03s elapsed (4 total ports)
Nmap scan report for 103.94.188.37
Host is up, received echo-reply ttl 59 (0.0054s latency).
Scanned at 2025-10-14 17:49:08 WIB for 0s

PORT      STATE SERVICE      REASON
22/tcp    open  ssh          syn-ack ttl 59
139/tcp   open  netbios-ssn  syn-ack ttl 59
445/tcp   open  microsoft-ds syn-ack ttl 59
35000/tcp open  heathview    syn-ack ttl 59

Read data files from: /usr/share/nmap
Nmap done: 1 IP address (1 host up) scanned in 0.15 seconds
           Raw packets sent: 8 (328B) | Rcvd: 5 (204B)


┌──(Persephone㉿zl0nm)-[~]
└─$ nmap -p- -T4 -v 103.94.188.37
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 17:49 WIB
Initiating Ping Scan at 17:49
Scanning 103.94.188.37 [4 ports]
Completed Ping Scan at 17:49, 0.03s elapsed (1 total hosts)
Initiating Parallel DNS resolution of 1 host. at 17:49
Completed Parallel DNS resolution of 1 host. at 17:49, 0.01s elapsed
Initiating SYN Stealth Scan at 17:49
Scanning 103.94.188.37 [65535 ports]
Increasing send delay for 103.94.188.37 from 0 to 5 due to 11 out of 11 dropped probes since last increase.
Increasing send delay for 103.94.188.37 from 5 to 10 due to 21 out of 52 dropped probes since last increase.
Discovered open port 445/tcp on 103.94.188.37
Discovered open port 139/tcp on 103.94.188.37
Discovered open port 22/tcp on 103.94.188.37
SYN Stealth Scan Timing: About 2.44% done; ETC: 18:10 (0:20:38 remaining)
SYN Stealth Scan Timing: About 6.96% done; ETC: 18:04 (0:13:36 remaining)
SYN Stealth Scan Timing: About 11.47% done; ETC: 18:02 (0:11:42 remaining)
SYN Stealth Scan Timing: About 15.98% done; ETC: 18:02 (0:10:36 remaining)
SYN Stealth Scan Timing: About 20.49% done; ETC: 18:01 (0:09:46 remaining)
SYN Stealth Scan Timing: About 25.00% done; ETC: 18:01 (0:09:03 remaining)
SYN Stealth Scan Timing: About 29.51% done; ETC: 18:01 (0:08:24 remaining)
SYN Stealth Scan Timing: About 34.02% done; ETC: 18:01 (0:07:47 remaining)
SYN Stealth Scan Timing: About 38.98% done; ETC: 18:01 (0:07:09 remaining)
SYN Stealth Scan Timing: About 43.94% done; ETC: 18:01 (0:06:32 remaining)
SYN Stealth Scan Timing: About 48.91% done; ETC: 18:00 (0:05:55 remaining)
SYN Stealth Scan Timing: About 53.87% done; ETC: 18:00 (0:05:19 remaining)
SYN Stealth Scan Timing: About 58.81% done; ETC: 18:00 (0:04:44 remaining)
SYN Stealth Scan Timing: About 63.77% done; ETC: 18:00 (0:04:09 remaining)
SYN Stealth Scan Timing: About 69.19% done; ETC: 18:00 (0:03:32 remaining)
SYN Stealth Scan Timing: About 74.45% done; ETC: 18:00 (0:02:55 remaining)
SYN Stealth Scan Timing: About 79.86% done; ETC: 18:00 (0:02:18 remaining)
SYN Stealth Scan Timing: About 85.28% done; ETC: 18:00 (0:01:41 remaining)
Discovered open port 35000/tcp on 103.94.188.37
SYN Stealth Scan Timing: About 90.24% done; ETC: 18:00 (0:01:07 remaining)
SYN Stealth Scan Timing: About 95.20% done; ETC: 18:00 (0:00:33 remaining)
Completed SYN Stealth Scan at 18:00, 684.08s elapsed (65535 total ports)
Nmap scan report for 103.94.188.37
Host is up (0.0036s latency).
Not shown: 65530 closed tcp ports (reset)
PORT      STATE    SERVICE
22/tcp    open     ssh
139/tcp   open     netbios-ssn
445/tcp   open     microsoft-ds
515/tcp   filtered printer
35000/tcp open     heathview

Read data files from: /usr/share/nmap
Nmap done: 1 IP address (1 host up) scanned in 684.22 seconds
           Raw packets sent: 67185 (2.956MB) | Rcvd: 65544 (2.622MB)

┌──(Persephone㉿zl0nm)-[~]
└─$ nmap -A -p22,139,445,35000 103.94.188.37
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 18:07 WIB
Stats: 0:01:46 elapsed; 0 hosts completed (1 up), 1 undergoing Service Scan
Service scan Timing: About 50.00% done; ETC: 18:10 (0:01:46 remaining)
Stats: 0:02:56 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 99.82% done; ETC: 18:10 (0:00:00 remaining)
Stats: 0:03:27 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 99.82% done; ETC: 18:10 (0:00:00 remaining)
Stats: 0:04:31 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 99.82% done; ETC: 18:11 (0:00:00 remaining)
Stats: 0:04:56 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 99.82% done; ETC: 18:12 (0:00:00 remaining)
Nmap scan report for 103.94.188.37
Host is up (0.011s latency).

PORT      STATE SERVICE       VERSION
22/tcp    open  ssh           OpenSSH 8.9p1 Ubuntu 3ubuntu0.13 (Ubuntu Linux; protocol 2.0)
139/tcp   open  netbios-ssn?
445/tcp   open  microsoft-ds?
35000/tcp open  http          Gunicorn
|_http-server-header: gunicorn
Warning: OSScan results may be unreliable because we could not find at least 1 open and 1 closed port
Aggressive OS guesses: Linux 4.19 - 5.15 (98%), Linux 4.15 - 5.19 (96%), Linux 4.19 (94%), Linux 5.0 - 5.14 (94%), OpenWrt 21.02 (Linux 5.4) (94%), MikroTik RouterOS 7.2 - 7.5 (Linux 5.6.3) (94%), Linux 2.6.32 (94%), Linux 2.6.32 or 3.10 (94%), Linux 4.0 - 4.4 (94%), Linux 4.15 (94%)
No exact OS matches for host (test conditions non-ideal).
Network Distance: 6 hops
Service Info: OS: Linux; CPE: cpe:/o:linux:linux_kernel

Host script results:
|_smb2-time: Protocol negotiation failed (SMB2)

TRACEROUTE (using port 443/tcp)
HOP RTT     ADDRESS
1   0.23 ms zl0nm.mshome.net (172.23.208.1)
2   5.98 ms 10.4.64.1
3   ... 5
6   9.80 ms 103.94.188.37

OS and Service detection performed. Please report any incorrect results at https://nmap.org/submit/ .
Nmap done: 1 IP address (1 host up) scanned in 330.48 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ sudo nmap -sS -sV -sC -O --traceroute --script vuln,http-enum,smb-enum-shares,smb-enum-users -p22,139,445,35000 -Pn 103.94.188.37 -oA nmap_full_scan
[sudo] password for Persephone:
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 18:21 WIB
Stats: 0:01:09 elapsed; 0 hosts completed (1 up), 1 undergoing Service Scan
Service scan Timing: About 50.00% done; ETC: 18:23 (0:00:58 remaining)
Stats: 0:02:08 elapsed; 0 hosts completed (1 up), 1 undergoing Traceroute
Traceroute Timing: About 32.26% done; ETC: 18:23 (0:00:06 remaining)
Nmap scan report for 103.94.188.37
Host is up (0.0096s latency).

PORT      STATE SERVICE       VERSION
22/tcp    open  ssh           OpenSSH 8.9p1 Ubuntu 3ubuntu0.13 (Ubuntu Linux; protocol 2.0)
139/tcp   open  netbios-ssn?
445/tcp   open  microsoft-ds?
35000/tcp open  http          Gunicorn
|_http-dombased-xss: Couldn't find any DOM based XSS.
|_http-vuln-cve2014-3704: ERROR: Script execution failed (use -d to debug)
|_http-stored-xss: Couldn't find any stored XSS vulnerabilities.
|_http-csrf: Couldn't find any CSRF vulnerabilities.
| http-slowloris-check:
|   VULNERABLE:
|   Slowloris DOS attack
|     State: LIKELY VULNERABLE
|     IDs:  CVE:CVE-2007-6750
|       Slowloris tries to keep many connections to the target web server open and hold
|       them open as long as possible.  It accomplishes this by opening connections to
|       the target web server and sending a partial request. By doing so, it starves
|       the http server's resources causing Denial Of Service.
|
|     Disclosure date: 2009-09-17
|     References:
|       http://ha.ckers.org/slowloris/
|_      https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2007-6750
|_http-server-header: gunicorn
|_http-aspnet-debug: ERROR: Script execution failed (use -d to debug)
Warning: OSScan results may be unreliable because we could not find at least 1 open and 1 closed port
Aggressive OS guesses: Linux 4.19 - 5.15 (98%), Linux 4.15 - 5.19 (96%), Linux 4.19 (94%), Linux 5.0 - 5.14 (94%), OpenWrt 21.02 (Linux 5.4) (94%), MikroTik RouterOS 7.2 - 7.5 (Linux 5.6.3) (94%), Linux 2.6.32 or 3.10 (94%), Linux 4.0 - 4.4 (94%), Linux 5.4 (93%), Linux 6.0 (93%)
No exact OS matches for host (test conditions non-ideal).
Network Distance: 6 hops
Service Info: OS: Linux; CPE: cpe:/o:linux:linux_kernel

Host script results:
|_smb-vuln-ms10-054: false
|_samba-vuln-cve-2012-1182: Could not negotiate a connection:SMB: Failed to receive bytes: TIMEOUT
|_smb-vuln-ms10-061: Could not negotiate a connection:SMB: Failed to receive bytes: TIMEOUT

TRACEROUTE (using port 139/tcp)
HOP RTT     ADDRESS
1   0.28 ms zl0nm.mshome.net (172.23.208.1)
2   7.67 ms 10.4.64.1
3   ... 5
6   6.37 ms 103.94.188.37

OS and Service detection performed. Please report any incorrect results at https://nmap.org/submit/ .
Nmap done: 1 IP address (1 host up) scanned in 264.21 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ nmap -sS -sV -sC -T4 -Pn --script vuln -p22,139,445,35000 103.94.188.37
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 18:31 WIB
Stats: 0:00:58 elapsed; 0 hosts completed (1 up), 1 undergoing Service Scan
Service scan Timing: About 25.00% done; ETC: 18:35 (0:02:27 remaining)
Stats: 0:01:03 elapsed; 0 hosts completed (1 up), 1 undergoing Service Scan
Service scan Timing: About 50.00% done; ETC: 18:33 (0:00:54 remaining)
Stats: 0:03:04 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 98.28% done; ETC: 18:34 (0:00:01 remaining)
Stats: 0:03:56 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 99.62% done; ETC: 18:35 (0:00:00 remaining)
Nmap scan report for 103.94.188.37
Host is up (0.0098s latency).

PORT      STATE SERVICE       VERSION
22/tcp    open  ssh           OpenSSH 8.9p1 Ubuntu 3ubuntu0.13 (Ubuntu Linux; protocol 2.0)
139/tcp   open  netbios-ssn?
445/tcp   open  microsoft-ds?
35000/tcp open  http          Gunicorn
|_http-stored-xss: Couldn't find any stored XSS vulnerabilities.
|_http-dombased-xss: Couldn't find any DOM based XSS.
|_http-csrf: Couldn't find any CSRF vulnerabilities.
|_http-vuln-cve2014-3704: ERROR: Script execution failed (use -d to debug)
|_http-aspnet-debug: ERROR: Script execution failed (use -d to debug)
|_http-server-header: gunicorn
| http-slowloris-check:
|   VULNERABLE:
|   Slowloris DOS attack
|     State: LIKELY VULNERABLE
|     IDs:  CVE:CVE-2007-6750
|       Slowloris tries to keep many connections to the target web server open and hold
|       them open as long as possible.  It accomplishes this by opening connections to
|       the target web server and sending a partial request. By doing so, it starves
|       the http server's resources causing Denial Of Service.
|
|     Disclosure date: 2009-09-17
|     References:
|       https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2007-6750
|_      http://ha.ckers.org/slowloris/
Service Info: OS: Linux; CPE: cpe:/o:linux:linux_kernel

Host script results:
|_smb-vuln-ms10-054: false
|_samba-vuln-cve-2012-1182: Could not negotiate a connection:SMB: Failed to receive bytes: TIMEOUT
|_smb-vuln-ms10-061: Could not negotiate a connection:SMB: Failed to receive bytes: TIMEOUT

Service detection performed. Please report any incorrect results at https://nmap.org/submit/ .
Nmap done: 1 IP address (1 host up) scanned in 243.65 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$

