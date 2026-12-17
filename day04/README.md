# Day 4: Docker networking basics

## What I built
- Created a Docker network `lab1` (subnet:172.19.0.0/16, gateway:172.19.0.1__)
- Started two Alpine containers, c1 (172.19.0.2) and c2 (172.19.0.3)
- Found the Linux bridge `br-c8f1060f95f1_` and the two veth pairs
  (c1 <-> veth, c2 <-> veth____)
- Compared the bridge, host and none networks
- Diagram: see `diagram.txt`

## Commands I used
| Command | What it does |
|---|---|
| `docker network create lab1` | |
| `docker run -dit --name c1 --network lab1 alpine` | |
| `docker exec c1 ping -c 3 c2` | |
| `ip -br link` | |
| `ip link show master br-____` | |
| `git check-ignore -v test.key` | |


## What I learned
- docker has its own network system

## Git lesson G4
- (What `.gitignore` does, what `git check-ignore -v` showed, and the rule about leaked secrets.)
