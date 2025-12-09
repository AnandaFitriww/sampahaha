┌──(Persephone㉿zl0nm)-[~]
└─$ nmap -p 22 --script ssh-hostkey,ssh2-enum-algos,sshv1 103.94.188.37
Starting Nmap 7.95 ( https://nmap.org ) at 2025-10-14 21:15 WIB
Nmap scan report for 103.94.188.37
Host is up (0.0097s latency).

PORT   STATE SERVICE
22/tcp open  ssh
|_ssh-hostkey: ERROR: Script execution failed (use -d to debug)

Nmap done: 1 IP address (1 host up) scanned in 30.26 seconds

┌──(Persephone㉿zl0nm)-[~]
└─$ ssh-audit -t 30 103.94.188.37
[exception] did not receive banner: timed out

┌──(Persephone㉿zl0nm)-[~]
└─$ nc 103.94.188.37 22
^C

┌──(Persephone㉿zl0nm)-[~]
└─$ ssh-keyscan -p 22 103.94.188.37

┌──(Persephone㉿zl0nm)-[~]
└─$

msf > use auxiliary/scanner/ssh/ssh_version
msf auxiliary(scanner/ssh/ssh_version) > set RHOSTS 103.94.188.37
RHOSTS => 103.94.188.37
msf auxiliary(scanner/ssh/ssh_version) > run
[*] Scanned 1 of 1 hosts (100% complete)
[*] Auxiliary module execution completed