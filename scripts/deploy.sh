#!/usr/bin/env bash
set -euo pipefail
kubectl apply -f manifests/deployment.yaml
kubectl rollout status deployment/resource-demo
kubectl get pods -o wide
