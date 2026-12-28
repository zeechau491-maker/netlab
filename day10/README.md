# Day 10: Subnetting a Network with VLSM

## Goal
Split `192.168.10.0/24` into subnets of different sizes for three departments and two router links, without overlaps.

## Requirements

| Subnet | Hosts needed |
|---|---|
| Sales | 60 |
| Admin | 28 |
| IT | 12 |
| Router link 1 | 2 |
| Router link 2 | 2 |

## Addressing table

| Subnet | Network | Mask | Usable range | Gateway | Broadcast | Usable |
|---|---|---|---|---|---|---|
| Sales | 192.168.10.0/26 | 255.255.255.192 | .1 - .62 | .1 | .63 | 62 |
| Admin | 192.168.10.64/27 | 255.255.255.224 | .65 - .94 | .65 | .95 | 30 |
| IT | 192.168.10.96/28 | 255.255.255.240 | .97 - .110 | .97 | .111 | 14 |
| Link 1 | 192.168.10.112/30 | 255.255.255.252 | .113 - .114 | n/a | .115 | 2 |
| Link 2 | 192.168.10.116/30 | 255.255.255.252 | .117 - .118 | n/a | .119 | 2 |

Free for growth: `192.168.10.120` - `192.168.10.255` (136 addresses)

```
0               64       96    112 116 120            255
|---- Sales ----|-Admin--|-IT--|L1 |L2 |---- free ------|
      /26          /27     /28  /30 /30
```

## Method
1. Sort the requirements from largest to smallest.
2. For each one, pick the smallest block where `size - 2` covers the hosts.
3. Place each block at the next free address, on a multiple of its size.
4. The gateway is the first usable address. It is counted as one extra address, and every subnet still has room.

## Verification

```bash
ipcalc -b 192.168.10.0/26
ipcalc -b 192.168.10.64/27
ipcalc -b 192.168.10.96/28
ipcalc -b 192.168.10.112/30
ipcalc -b 192.168.10.116/30
ipcalc -b 192.168.10.0/24 -s 60 28 12 2 2
```


## What I learned
- VLSM gives each subnet a size that fits its need, so fewer addresses are wasted.
- Two addresses in each of these subnets are reserved: network and broadcast.
- Placing the biggest blocks first keeps every subnet aligned, with no gaps.
