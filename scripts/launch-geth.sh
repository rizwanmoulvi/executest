#!/bin/bash

# Launch Geth nodes
NODES=${1:-10}
START_PORT=30303
RPC_START=8545

echo "Launching $NODES Geth nodes..."

for ((i=0; i<$NODES; i++)); do
    PORT=$((START_PORT + i))
    RPC_PORT=$((RPC_START + i))
    
    docker run -d \
        --name "executest-geth-$i" \
        -p $PORT:$PORT \
        -p $RPC_PORT:$RPC_PORT \
        ethereum/client-go:v1.13.5 \
        --networkid 1337 \
        --port $PORT \
        --http \
        --http.port $RPC_PORT \
        --http.addr "0.0.0.0" \
        --syncmode snap \
        --metrics \
        --metrics.port $((9090 + i))
    
    echo "Started Geth node $i on port $PORT (RPC: $RPC_PORT)"
done

echo "All Geth nodes launched successfully"
