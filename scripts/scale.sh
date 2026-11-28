#!/usr/bin/env bash
set -euo pipefail
kubectl scale deployment resource-demo --replicas=12
kubectl rollout status deployment/resource-demo
kubectl get pods -o wide
