#!/usr/bin/env bash
# teardown.sh - removes the red/blue lab
set -uo pipefail

ip netns del red  2>/dev/null || true
ip netns del blue 2>/dev/null || true
echo "Removed namespaces red and blue."
