# Day 9: Subnet masks and CIDR

## What I built
- `subnet-practice.md`: 20 subnet problems (network, broadcast, first and last host)
- `check.sh`: a Bash script that marks my answers

**Score:** 6/20 so far

## Commands used
```bash
bash check.sh    # mark my answers
```

## What broke and how I fixed it
- I mixed up the block size (256) with the highest number (255). Counting starts at 0.

## What I learned
- The slash number is how many bits are locked as the network.
- Jump sizes: /24 = 256, /25 = 128, /26 = 64, /27 = 32, /28 = 16, /29 = 8, /30 = 4.
- Network = start of the block. Broadcast = next block minus 1.
- First host = network + 1. Last host = broadcast - 1.
