#!/bin/bash

echo "Stopping all Executest containers..."
docker stop $(docker ps -q --filter name=executest) 2>/dev/null || true

echo "Removing all Executest containers..."
docker rm $(docker ps -aq --filter name=executest) 2>/dev/null || true

echo "Cleanup complete"
