# Day 6: TCP vs UDP, ports, 3-way handshake

## What I built
Two netshoot containers (`server` and `client`) on a Docker network called `day06`, using netcat to talk and tcpdump to watch.

## Commands used
```bash
sudo docker network create day06
sudo docker run -d --name server --network day06 nicolaka/netshoot sleep infinity
sudo docker run -d --name client --network day06 nicolaka/netshoot sleep infinity
sudo docker exec -it server tcpdump -i eth0 -nn 'port 9000 or icmp'
sudo docker exec -it server nc -l -v 9000          # TCP listen
sudo docker exec -it client nc -v server 9000      # TCP connect
sudo docker exec -it server nc -u -l -v 9000       # UDP listen
sudo docker exec -it client nc -u server 9000      # UDP send
```

## Handshake I captured
```
(paste your [S], [S.] and [.] lines here)
```

## TCP vs UDP
- TCP connects first (SYN, SYN-ACK, ACK), acknowledges data and keeps it in order.
- UDP just sends, with no handshake and no acknowledgement.

## 15 common ports
| Port | Protocol | Service |
|---|---|---|
| 20/21 | TCP | FTP |
| 22 | TCP | SSH |
| 23 | TCP | Telnet |
| 25 | TCP | SMTP |
| 53 | UDP/TCP | DNS |
| 67/68 | UDP | DHCP |
| 69 | UDP | TFTP |
| 80 | TCP | HTTP |
| 110 | TCP | POP3 |
| 123 | UDP | NTP |
| 143 | TCP | IMAP |
| 161 | UDP | SNMP |
| 179 | TCP | BGP |
| 443 | TCP (UDP for HTTP/3) | HTTPS |
| 3389 | TCP/UDP | RDP |

## What broke and how I fixed it
- I typed `h -c` instead of `sh -c`, so Docker said the executable wasn't found. Adding the `s` fixed it.

## What I learned
- A port picks the program on a machine; an IP address picks the machine.
- `git restore` throws away uncommitted edits; `git revert` undoes a commit by making a new one.
