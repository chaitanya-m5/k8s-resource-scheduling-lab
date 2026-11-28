#!/usr/bin/env bash
set -euo pipefail
echo "=== Nodes ==="
kubectl get nodes -o wide
echo "=== Pods ==="
kubectl get pods -o wide
echo "=== Recent events ==="
kubectl get events --sort-by=.metadata.creationTimestamp
echo "=== Node metrics (requires Metrics Server) ==="
kubectl top nodes || true
echo "=== Pod metrics (requires Metrics Server) ==="
kubectl top pods || true
echo "=== Service and endpoints ==="
kubectl get service nginx-service 2>/dev/null || true
kubectl get endpoints nginx-service 2>/dev/null || true
kubectl get endpointslices 2>/dev/null || true
