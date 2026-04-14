#!/bin/bash

NODE=$(kubectl get nodes -o jsonpath='{.items[0].metadata.name}')

echo "Using node: $NODE"

# Label node (safe overwrite)
kubectl label node $NODE type=high-memory --overwrite

# Taint node (safe overwrite)
kubectl taint nodes $NODE database-only=true:NoSchedule --overwrite