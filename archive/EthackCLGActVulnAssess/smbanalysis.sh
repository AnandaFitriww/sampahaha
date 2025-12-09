┌──(Persephone㉿zl0nm)-[~]
└─$ enum4linux -a 103.94.188.37
Starting enum4linux v0.9.1 ( http://labs.portcullis.co.uk/application/enum4linux/ ) on Mon Oct 13 11:57:07 2025

 =========================================( Target Information )=========================================

Target ........... 103.94.188.37
RID Range ........ 500-550,1000-1050
Username ......... ''
Password ......... ''
Known Usernames .. administrator, guest, krbtgt, domain admins, root, bin, none


 ===========================( Enumerating Workgroup/Domain on 103.94.188.37 )===========================


[E] Can't find workgroup/domain



 ===============================( Nbtstat Information for 103.94.188.37 )===============================

Looking up status of 103.94.188.37
No reply from 103.94.188.37

 ===================================( Session Check on 103.94.188.37 )===================================


[E] Server doesn't allow session using username '', password ''.  Aborting remainder of tests.


┌──(Persephone㉿zl0nm)-[~]
└─$ nmap --script "safe or smb-enum-*" -p 445 103.94.188.37
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-13 11:58 +07
No profinet devices in the subnet
Pre-scan script results:
|_hostmap-robtex: *TEMPORARILY DISABLED* due to changes in Robtex's API. See https://www.robtex.com/api/
|_eap-info: please specify an interface with -e
|_multicast-profinet-discovery: 0
| targets-asn:
|_  targets-asn.asn is a mandatory parameter
|_http-robtex-shared-ns: *TEMPORARILY DISABLED* due to changes in Robtex's API. See https://www.robtex.com/api/
| broadcast-igmp-discovery:
|   172.23.208.1
|     Interface: eth0
|     Version: 2
|     Group: 224.0.0.251
|     Description: mDNS (rfc6762)
|   172.23.208.1
|     Interface: eth0
|     Version: 2
|     Group: 239.255.255.250
|     Description: Organization-Local Scope (rfc2365)
|_  Use the newtargets script-arg to add the results as targets
Nmap scan report for 103.94.188.37
Host is up (0.0043s latency).

PORT    STATE SERVICE
445/tcp open  microsoft-ds
|_smb-enum-services: ERROR: Script execution failed (use -d to debug)

Host script results:
|_path-mtu: PMTU == 1500
| unusual-port:
|_  WARNING: this script depends on Nmap's service/version detection (-sV)
|_whois-domain: You should provide a domain name.
| whois-ip: Record found at whois.apnic.net
| inetnum: 103.94.188.0 - 103.94.191.255
| netname: IDNIC-ITS-ID
| descr: Institut Teknologi Sepuluh Nopember Surabaya
|_country: ID
| port-states:
|   tcp:
|_    open: 445
|_fcrdns: FAIL (No PTR record)
| dns-blacklist:
|   PROXY
|     tor.dan.me.uk - FAIL
|     dnsbl.tornevall.org - FAIL
|   SPAM
|     list.quorum.to - SPAM
|_    l2.apews.org - FAIL
|_msrpc-enum: Could not negotiate a connection:SMB: Failed to receive bytes: TIMEOUT
| smb-mbenum:
|_  ERROR: Failed to connect to browser service: Could not negotiate a connection:SMB: Failed to receive bytes: TIMEOUT
|_smb2-capabilities: SMB 2+ not supported
| asn-query:
| BGP: 103.94.188.0/22 | Country: ID
|   Origin AS: 38331 - ITS-AS-ID-AP Institut Teknologi Sepuluh Nopember, ID
|_    Peer AS: 7713
|_ipidseq: All zeros
Bug in ip-geolocation-geoplugin: no string output.
|_smb2-time: Protocol negotiation failed (SMB2)

Post-scan script results:
| reverse-index:
|_  445/tcp: 103.94.188.37
Nmap done: 1 IP address (1 host up) scanned in 179.45 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ nmblookup -A 103.94.188.37
smbclient -L //103.94.188.37/ -N
Looking up status of 103.94.188.37
No reply from 103.94.188.37

Protocol negotiation (with timeout 20000 ms) timed out against server 103.94.188.37

┌──(Persephone㉿zl0nm)-[~]
└─$ smbclient //103.94.188.37/share_name -N
Protocol negotiation (with timeout 20000 ms) timed out against server 103.94.188.37

┌──(Persephone㉿zl0nm)-[~]
└─$ sudo nmap -p445 --script smb-enum-users,smb-enum-shares,smb-os-discovery --max-retries 1 --host-timeout 60s 103.94.188.37
[sudo] password for Persephone:
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 20:32 WIB
Stats: 0:00:33 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 66.67% done; ETC: 20:33 (0:00:16 remaining)
Nmap scan report for 103.94.188.37
Host is up (0.0092s latency).

PORT    STATE SERVICE
445/tcp open  microsoft-ds

Nmap done: 1 IP address (1 host up) scanned in 33.72 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ nmap --script smb-protocols -p445 103.94.188.37
nmap --script smb-security-mode -p445 103.94.188.37
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 20:36 WIB
Nmap scan report for 103.94.188.37
Host is up (0.012s latency).

PORT    STATE SERVICE
445/tcp open  microsoft-ds

Nmap done: 1 IP address (1 host up) scanned in 22.21 seconds
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 20:36 WIB
Nmap scan report for 103.94.188.37
Host is up (0.011s latency).

PORT    STATE SERVICE
445/tcp open  microsoft-ds

Nmap done: 1 IP address (1 host up) scanned in 11.18 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ nmap -A -sV -sC -T4 103.94.188.37 -p- -oN smb_full.nmap
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 20:47 WIB
Stats: 0:04:54 elapsed; 0 hosts completed (1 up), 1 undergoing Script Scan
NSE Timing: About 99.82% done; ETC: 20:52 (0:00:00 remaining)
Nmap scan report for 103.94.188.37
Host is up (0.0096s latency).
Not shown: 65530 closed tcp ports (reset)
PORT      STATE    SERVICE       VERSION
22/tcp    open     ssh           OpenSSH 8.9p1 Ubuntu 3ubuntu0.13 (Ubuntu Linux; protocol 2.0)
139/tcp   open     netbios-ssn?
445/tcp   open     microsoft-ds?
515/tcp   filtered printer
35000/tcp open     http          Gunicorn
|_http-server-header: gunicorn
Aggressive OS guesses: Linux 4.19 - 5.15 (98%), Linux 2.6.32 (94%), Linux 4.0 - 4.4 (94%), Linux 4.15 (94%), IPFire 2.27 (Linux 5.15 - 6.1) (94%), Linux 2.6.32 or 3.10 (93%), Linux 5.4 (93%), Linux 2.6.32 - 2.6.35 (92%), Linux 2.6.32 - 2.6.39 (92%), Linux 5.0 - 5.14 (91%)
No exact OS matches for host (test conditions non-ideal).
Network Distance: 6 hops
Service Info: OS: Linux; CPE: cpe:/o:linux:linux_kernel

Host script results:
|_smb2-time: Protocol negotiation failed (SMB2)

TRACEROUTE (using port 143/tcp)
HOP RTT      ADDRESS
1   0.26 ms  zl0nm.mshome.net (172.23.208.1)
2   10.88 ms 10.4.64.1
3   ... 5
6   10.45 ms 103.94.188.37

OS and Service detection performed. Please report any incorrect results at https://nmap.org/submit/ .
Nmap done: 1 IP address (1 host up) scanned in 338.55 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ nmap  -p 445 103.94.188.37 --script=smb-vuln-ms10-054 --script-args unsa
fe
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 20:57 WIB
Nmap scan report for 103.94.188.37
Host is up (0.0098s latency).

PORT    STATE SERVICE
445/tcp open  microsoft-ds

Host script results:
|_smb-vuln-ms10-054: ERROR: Script execution failed (use -d to debug)

Nmap done: 1 IP address (1 host up) scanned in 11.19 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ nmap  -p 445 103.94.188.37 --script=smb-vuln-ms10-061
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 21:01 WIB
Nmap scan report for 103.94.188.37
Host is up (0.0098s latency).

PORT    STATE SERVICE
445/tcp open  microsoft-ds

Host script results:
|_smb-vuln-ms10-061: Could not negotiate a connection:SMB: Failed to receive bytes: TIMEOUT

Nmap done: 1 IP address (1 host up) scanned in 11.21 seconds

msf auxiliary(scanner/smb/smb_version) > show options

Module options (auxiliary/scanner/smb/smb_version):

   Name     Current Setting  Required  Description
   ----     ---------------  --------  -----------
   RHOSTS   103.94.188.37    yes       The target host(s), see https://docs.metasploit.com/docs/using
                                       -metasploit/basics/using-metasploit.html
   RPORT                     no        The target port (TCP)
   THREADS  1                yes       The number of concurrent threads (max one per host)


View the full module info with the info, or info -d command.

msf auxiliary(scanner/smb/smb_version) > exploit
[*] 103.94.188.37         - Scanned 1 of 1 hosts (100% complete)
[*] Auxiliary module execution completed