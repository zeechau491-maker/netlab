#!/usr/bin/env bash
# build.sh - creates namespaces red and blue joined by a veth pair
set -euo pipefail

# Re-running safely: stop if the lab already exists
if ip netns list | grep -qw red; then
  echo "red already exists. Run ./teardown.sh first." >&2
  exit 1
fi

ip netns add red
ip netns add blue

ip link add veth-red type veth peer name veth-blue
ip link set veth-red netns red
ip link set veth-blue netns blue

ip netns exec red  ip addr add 10.0.0.1/24 dev veth-red
ip netns exec blue ip addr add 10.0.0.2/24 dev veth-blue

ip netns exec red  ip link set lo up
ip netns exec red  ip link set veth-red up
ip netns exec blue ip link set lo up
ip netns exec blue ip link set veth-blue up

set -eou 
RED_IP=10.0.0.1/24
BLUE_IP=10.0.0.2/24


echo "Built. Test with: sudo ip netns exec red ping -c 3 10.0.0.2"

