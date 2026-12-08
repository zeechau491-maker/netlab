cat > README.md << 'EOF'
# Day 2: Linux network commands

## What I built
A cheat sheet (`commands.md`) built from real output on my own machine, using `ip`, `ss`, `ping`, `traceroute` and `mtr` against three sites. I also set up SSH access to GitHub and pushed my `netlab` repo.

## My machine
- Interface: wlp0s20f3 (Wi-Fi), IP 10.0.0.142/24, MAC <fill in> (from `ip link show wlp0s20f3`)
- Default gateway: 10.0.0.254, MAC <fill in> (from `ip neigh`)
- Docker interfaces I noticed: docker0 (172.17.0.1/16), br-34f0e29bab02 (172.18.0.1/16), and four veth interfaces, one per running container
- My ISP uses 100.x.x.x addresses on some hops, which is CGNAT (shared public IPs)

## Commands used
- `ip a` / `ip -br a`: lists interfaces, their state and IPs
- `ip r` / `ip route get`: shows the routing table and which rule a destination would use
- `ip neigh`: shows the IP-to-MAC table (ARP cache) for devices on my local network
- `ss -tulpn`: shows listening TCP/UDP ports and the process that owns each
- `ping`: tests reachability and round-trip time
- `traceroute`: shows each router hop between me and a destination
- `mtr`: traceroute and ping combined, with loss % per hop
- `ssh` / `git`: connect to GitHub with a key and push my repo

## Results for my three sites (from `mtr -4 -rwn`)
| Site | Last hop reached? | Avg latency | Loss at last hop |
|---|---|---|---|
| 1.1.1.1 | Yes (1.1.1.1) | 63.3 ms | 10% (1 of 10 probes) |
| wikipedia.org | Yes (185.15.58.224) | 162.8 ms | 0% |
| bbc.co.uk | Yes (151.101.192.81) | 57.7 ms | 0% |

## What broke
- IPv6: `ping -6 wikipedia.org` failed with `Destination unreachable: No route`, sent by my ISP's router (2c0f:f9a8:3::48). My ISP gives me IPv6 addresses but has no IPv6 route to Wikipedia. IPv4 worked end to end, so I use `-4` for predictable results.
- Wi-Fi jitter: pinging my own router gave min 2.1 ms, avg 90.2 ms, max 260 ms, mdev 84 ms, with 0% loss. Packets were delayed unevenly, not lost. Since I'm on Wi-Fi, the unstable part is most likely the link between my laptop and the router.

## What I learned
- `???` in the middle of a trace means that router ignores probes. If later hops answer and the trace ends at the destination, traffic is passing through it fine.
- Loss at the last hop only matters when the last hop is the destination itself.
- A high `mdev` means the reply times vary a lot (jitter), which is about consistency, not speed.
- `0.0.0.0:22` listens on all interfaces, so other machines can connect. `127.0.0.1:22` listens only on my own machine.
- A big latency jump between two hops suggests a long-distance link. A low Best with a high Avg suggests local jitter.

## Still unsure about
- How to confirm whether my Wi-Fi signal is the cause (I haven't run `iw dev wlp0s20f3 link` yet).
- What the second `100.x.x.x` address on one hop means in detail (I think it is load balancing).
EOF
