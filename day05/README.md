cat > day05/README.md << 'EOF'
# Day 5 - Linux network namespaces

## What I built
Two Linux network namespaces, `red` and `blue`, joined by a veth pair (a virtual cable).

- `red` has `veth-red` with address `10.0.0.1/24`
- `blue` has `veth-blue` with address `10.0.0.2/24`
- The two can ping each other, but neither can reach the internet.

```
 +------------------+                  +------------------+
 |       red        |                  |       blue       |
 |  veth-red -------+------------------+------- veth-blue |
 |  10.0.0.1/24     |   (veth pair)    |     10.0.0.2/24  |
 +------------------+                  +------------------+
```

## Files
- `build.sh` - creates both namespaces, the veth pair, addresses, and brings everything up
- `teardown.sh` - deletes both namespaces (this also removes the veth pair)

Usage:
```bash
sudo ./build.sh
sudo ip netns exec red ping -c 3 10.0.0.2
sudo ./teardown.sh
```

## Commands used
| Command | What it does |
|---|---|
| `ip netns add NAME` | creates a network namespace |
| `ip link add A type veth peer name B` | creates a veth pair |
| `ip link set DEV netns NAME` | moves an interface into a namespace |
| `ip netns exec NAME CMD` | runs a command inside a namespace |
| `ip addr add ADDR dev DEV` | assigns an IP address |
| `ip link set DEV up` | switches an interface on |
| `ip neigh` | shows the ARP table |
| `ping -c 3 IP` | sends 3 pings |

## Git (G5: branches)
Created branch `rewrite-build-script`, changed `build.sh` to use `RED_IP` and `BLUE_IP` variables, committed, merged into `main` (fast-forward), and deleted the branch.

## What broke
- (write what went wrong, or "nothing" if all worked)
- (write how you fixed it)

## What I learned
- A network namespace is a private copy of the network stack.
- A veth pair is a virtual cable; each end goes in a different namespace.
- Interfaces start DOWN and must be switched on.
- This is what Docker does for every container.
- (add one thing in your own words)
EOF
