# Day 1: OSI & TCP/IP Models

## What I built
A packet capture of my own machine's traffic, with one packet taken apart layer by layer to show encapsulation. I also made my first Git commit in the `netlab` repo.

## Commands used
| Command | What it does |
|---|---|
| `docker run --rm nicolaka/netshoot ip a` | Shows a container's interface, MAC and IP |
| `sudo tshark -D` | Lists interfaces tshark can capture on |
| `sudo tshark -i <interface> -c 50 -w /tmp/capture.pcap` | Captures 50 packets to a file |
| `tshark -r capture.pcap -T fields -e frame.number -e frame.protocols` | Shows the stack of layers in each packet |
| `tshark -r capture.pcap -Y "frame.number == N" -O eth,ip,tcp` | Shows the full headers of one packet |
| `ip -br a`, `ip route`, `ip neigh show` | Show interfaces, routes, and known neighbours |

## The models
**OSI (7 layers):** Application, Presentation, Session, Transport, Network, Data Link, Physical. This is the vocabulary engineers use ("that's a layer 2 problem").

**TCP/IP (4 layers):** Application, Transport, Internet, Network Access. This is what the internet actually runs.

Encapsulation wraps data on the way down: data gets a TCP header (segment, L4), then an IP header (packet, L3), then an Ethernet header (frame, L2), then becomes signals (bits, L1). The receiver reverses it.

## Container network (netshoot)
- MAC address: 52:a1:d3:a6:d7:5d brd ff:ff:ff:ff:ff:ff
- IP address: 172.17.0.3/16
- A container has its own private network, separate from my machine's.

## Encapsulation diagram (a real packet from my capture)

```
DATA (what the browser sends, encrypted with TLS)
  ↓ TCP header: Src Port 51376, Dst Port 443          → SEGMENT (L4)
  ↓ IP header:  Src 10.0.0.142, Dst 160.79.104.10     → PACKET  (L3)
                (Don't Fragment flag set, Fragment Offset 0)
  ↓ Ethernet:   Src 70:a6:cc:28:aa:0a (Intel NIC)
                Dst c4:0f:a6:b8:c2:4c (next hop: router) → FRAME  (L2)
  ↓ electrical / radio signals                         → BITS   (L1)
```

### What each layer tells me
- **L4:** Source port 51376 is a random "ephemeral" port my computer picked for this connection. Destination port 443 is HTTPS, so the data is encrypted with TLS.
- **L3:** The IP addresses stay the same all the way across the internet: my machine (10.0.0.142) to a remote server (160.79.104.10). The Don't Fragment flag tells routers not to split the packet.
- **L2:** MAC addresses only work on one local link. The destination MAC is the next hop (my router), not the remote server. The MAC changes at every hop, while the IP stays the same.
- **L1:** Not visible in tshark. It only sees the bits after they've been decoded.

## Five labelled packets
| Packet # | L2 (MAC src → dst) | L3 (IP src → dst) | L4 (proto, ports) | L7 |
|---|---|---|---|---|
| `<n>` | 70:a6:cc:28:aa:0a → c4:0f:a6:b8:c2:4c | 10.0.0.142 → 160.79.104.10 | TCP 51376 → 443 | TLS |
| `<n>` | | | | |
| `<n>` | | | | |
| `<n>` | | | | |
| `<n>` | | | | |

## Git (first commit)
- `git status` before `git add`:
- `git status` after `git add`
- `git log --oneline`

## What broke
- `tshark` said "Permission denied" when writing the capture to my home folder, even with `sudo`. Cause: when run as root, tshark's capture helper drops privileges before writing the file. Fix: capture to `/tmp`, then move the file and `chown` it to myself.
- I first gave an IP address where tshark wanted an interface name. The interface name is the word after `dev` in `ip route`, or the first word on the matching line of `ip -br a`.
- I labelled the IP header flags as layer 1. They belong to layer 2
