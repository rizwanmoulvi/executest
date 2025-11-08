#!/bin/bash

# Launch Besu nodes
NODES=${1:-10}
START_PORT=30403
RPC_START=8645

echo "Launching $NODES Besu nodes..."

for ((i=0; i<$NODES; i++)); do
    PORT=$((START_PORT + i))
    RPC_PORT=$((RPC_START + i))
    
    docker run -d \
        --name "executest-besu-$i" \
        -p $PORT:$PORT \
        -p $RPC_PORT:$RPC_PORT \
        hyperledger/besu:23.10.2 \
        --network-id=1337 \
        --p2p-port=$PORT \
        --rpc-http-enabled \
        --rpc-http-port=$RPC_PORT \
        --rpc-http-host="0.0.0.0" \
        --metrics-enabled \
        --metrics-port=$((9190 + i))
    
    echo "Started Besu node $i on port $PORT (RPC: $RPC_PORT)"
done

echo "All Besu nodes launched successfully"
