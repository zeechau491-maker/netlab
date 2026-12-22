# Two-Subnet Docker Router
Two Docker networks joined by a container acting as a router.

## Diagram
```
client1 10.10.1.10 --- .254 [router] .254 --- 10.10.2.10 client2
        10.10.1.0/24                10.10.2.0/24
```

## What this demonstrates
IP forwarding, static routes and troubleshooting.

## Requirements
Linux, Docker 28 or newer, Docker Compose.

## How to run
```
sudo docker compose up -d
sudo docker exec client1 ping -c 3 10.10.2.10
sudo docker exec client1 traceroute -n 10.10.2.10
sudo docker compose down
```

## Addresses
| Device | Address |
|---|---|
| client1 | 10.10.1.10 |
| router | 10.10.1.254 and 10.10.2.254 |
| client2 | 10.10.2.10 |

## Expected result
No packet loss. Traceroute shows 10.10.1.254, then 10.10.2.10.

## Troubleshooting
If traceroute shows 10.10.1.1 first, the route to the router is missing:
`sudo docker exec client1 ip route replace 10.10.2.0/24 via 10.10.1.254`

## What I learned
A successful ping does not prove traffic took the path I wanted.
