#!/bin/bash

# Launch Nethermind nodes
NODES=${1:-10}
START_PORT=30503
RPC_START=8745

echo "Launching $NODES Nethermind nodes..."

for ((i=0; i<$NODES; i++)); do
    PORT=$((START_PORT + i))
    RPC_PORT=$((RPC_START + i))
    
    docker run -d \
        --name "executest-nethermind-$i" \
        -p $PORT:$PORT \
        -p $RPC_PORT:$RPC_PORT \
        nethermind/nethermind:1.25.4 \
        --Network.P2PPort $PORT \
        --JsonRpc.Enabled true \
        --JsonRpc.Port $RPC_PORT \
        --JsonRpc.Host "0.0.0.0" \
        --Metrics.Enabled true \
        --Metrics.ExposePort $((9290 + i))
    
    echo "Started Nethermind node $i on port $PORT (RPC: $RPC_PORT)"
done

echo "All Nethermind nodes launched successfully"
