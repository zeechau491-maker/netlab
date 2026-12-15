# Day 3: Ethernet, MAC addresses, ARP

## What I built
I captured live ARP traffic on my Wi-Fi interface with tcpdump and read the Ethernet headers to see who asked, who answered, and whether each frame was broadcast or unicast. I also checked my ARP cache before and after.

## My lab details
- Interface: wlp0s20f3
- My IP: 10.0.8.142
- My MAC: 70:a6:cc:28:aa:0a
- Gateway IP: 10.0.0.254
- Gateway MAC: c4:0f:a6:b8:c2:4c
- Capture: 108 packets captured, 0 dropped by the kernel (16:17:56 to 16:23:44)

## Commands I used
| Command | What it does |
|---|---|
| `ip neigh show` | Shows my ARP cache (IP-to-MAC answers my machine remembers). |
| `sudo ip neigh flush all` | Clears the ARP cache so a fresh ARP exchange is needed. |
| `sudo tcpdump -n -e -i wlp0s20f3 arp` | Captures only ARP frames; `-n` shows raw IPs, `-e` shows the MAC addresses. |
| `ping -c 3 10.0.0.254` | Pings the gateway to trigger ARP. |

## Capture annotation
![ARP capture](arp-capture.png)

- **Who asked?** The gateway (10.0.0.254, MAC c4:0f:a6:b8:c2:4c) asked "who has 10.0.0.132?" and "who has 10.0.0.142?".
- **Who answered?** 10.0.0.142 (MAC 70:a6:cc:28:aa:0a) replied "10.0.0.142 is-at 70:a6:cc:28:aa:0a". Nobody answered for 10.0.0.132 in this capture.
- **Why was the request a broadcast?** For 10.0.0.132 the gateway had no MAC for it, so it sent to ff:ff:ff:ff:ff:ff and asked everyone on the LAN.
- **Why was the reply a unicast?** The reply goes straight to the asker's MAC (c4:0f:a6:b8:c2:4c), because the request already told the responder who asked.
- **Why was one request unicast?** For 10.0.0.142 the gateway already knew the MAC, so it re-checked the entry by asking that MAC directly instead of broadcasting

## What I noticed
- The same ARP exchange repeated about every 28 seconds. Devices keep re-verifying their neighbours.
- `ip neigh show` also listed IPv6 neighbours and a Docker bridge entry (172.18.0.2 on a br- interface).
- Every ARP line had ethertype ARP (0x0806)
