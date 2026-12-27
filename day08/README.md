# Day 8: IPv4 and binary

## What I built
- `conversions.txt`: 20 IPv4 addresses to convert to binary by hand
- `check.sh`: a script that checks my answers against `ipcalc`

**Score:** __/20

## Commands used
```bash
sudo apt update && sudo apt install -y ipcalc
ipcalc -n 192.168.1.10/24   # show an address in binary
bash check.sh               # check my conversions
ip -4 -br addr              # list my IPv4 addresses
```

## What broke and how I fixed it
- 

## What I learned
- An IPv4 address is 32 bits, written as 4 octets.
- Place values in an octet: 128 64 32 16 8 4 2 1.
- `/12` means the first 12 bits are fixed and the other 20 can change.
- In `172.16.0.0/12` the second octet runs from 16 to 31, so `172.32.0.1` is not private.

### Private ranges (RFC 1918)
| Block | Range |
|---|---|
| `10.0.0.0/8` | 10.0.0.0 to 10.255.255.255 |
| `172.16.0.0/12` | 172.16.0.0 to 172.31.255.255 |
| `192.168.0.0/16` | 192.168.0.0 to 192.168.255.255 |
