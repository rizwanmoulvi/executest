#!/bin/bash

# Launch all execution clients
set -e

GETH_COUNT=${1:-34}
BESU_COUNT=${2:-33}
NETHERMIND_COUNT=${3:-33}

echo "==================================="
echo "Executest - Mass Client Launcher"
echo "==================================="
echo ""
echo "Configuration:"
echo "  Geth nodes: $GETH_COUNT"
echo "  Besu nodes: $BESU_COUNT"
echo "  Nethermind nodes: $NETHERMIND_COUNT"
echo "  Total: $((GETH_COUNT + BESU_COUNT + NETHERMIND_COUNT)) nodes"
echo ""

read -p "Proceed with launch? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Launch cancelled"
    exit 0
fi

echo ""
echo "Launching Geth nodes..."
./scripts/launch-geth.sh $GETH_COUNT

echo ""
echo "Launching Besu nodes..."
./scripts/launch-besu.sh $BESU_COUNT

echo ""
echo "Launching Nethermind nodes..."
./scripts/launch-nethermind.sh $NETHERMIND_COUNT

echo ""
echo "==================================="
echo "All nodes launched successfully!"
echo "==================================="
echo ""
echo "Monitor with: ./scripts/monitor.sh"
echo "Stop all: docker stop \$(docker ps -q --filter name=executest)"
