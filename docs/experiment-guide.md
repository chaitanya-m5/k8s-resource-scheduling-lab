# Experiment Guide

## Aim

Analyze resource allocation, pod scheduling, and load balancing in an existing three-node Kubernetes cluster by deploying an application, configuring CPU and memory requests and limits, observing pod distribution, and testing Service load balancing.

## Requirements

- Existing three-node Kubernetes cluster.
- `kubectl` connected to the intended cluster.
- Internet connectivity to download the Nginx image.
- PowerShell or a terminal.
- Metrics Server for live `kubectl top` readings.

## Procedure

### 1. Verify the cluster

```bash
kubectl get nodes -o wide
```

Confirm that all three expected nodes are `Ready`. Record their names and roles.

### 2. Analyze available resources

```bash
kubectl top nodes
kubectl get deployment metrics-server -n kube-system
```

Compare CPU and memory use across nodes. `kubectl top` reports observed usage, while node descriptions also show capacity, allocatable resources, and requested-resource allocation.

### 3. Deploy six Nginx replicas

```bash
kubectl apply -f manifests/deployment.yaml
kubectl rollout status deployment/resource-demo
kubectl get deployment resource-demo
```

Each pod requests `100m` CPU and `64Mi` memory, with limits of `200m` CPU and `128Mi` memory.

### 4. Analyze scheduling

```bash
kubectl get pods -o wide
kubectl get events --sort-by=.metadata.creationTimestamp
```

Use the `NODE` column to see where pods were placed. Do not assume an equal number of pods per node: scheduling depends on available allocatable resources, node conditions, affinity/taints, and other constraints.

### 5. Analyze resource allocation

```bash
kubectl describe nodes
kubectl top pods
```

Inspect each node's `Allocated resources` section. Compare requested resources with live CPU/memory consumption; these are different measurements.

### 6. Scale to twelve replicas

```bash
kubectl scale deployment resource-demo --replicas=12
kubectl rollout status deployment/resource-demo
kubectl get pods -o wide
```

Record the new pod distribution and compare it with the six-replica state.

### 7. Create a NodePort Service

```bash
kubectl apply -f manifests/service.yaml
kubectl get service nginx-service
```

The Service selects pods labelled `app: resource-demo` and exposes TCP port `30080` on cluster nodes, subject to networking and firewall configuration.

### 8. Verify backend endpoints

```bash
kubectl get endpoints nginx-service
kubectl get endpointslices
```

Check that healthy Nginx pods appear as Service backends.

### 9. Test the application

Open:

```text
http://NODE-IP:30080
```

Replace `NODE-IP` with a node IP reachable from your computer. You should see the Nginx welcome page if the network path is available. A successful page response proves Service access, but does not prove equal request counts per pod.

### 10. Observe utilization again

```bash
kubectl top nodes
kubectl top pods
```

Compare readings before and after scaling. Note that pod placement and actual resource consumption are not the same thing.

### 11. Clean up

```bash
kubectl delete -f manifests/service.yaml
kubectl delete -f manifests/deployment.yaml
```

The experiment resources are removed; the cluster remains.

## Optional extension: resource-constrained scheduling

Temporarily increase a pod's CPU request beyond what a node can accommodate, then inspect scheduling:

```bash
kubectl get pods -o wide
kubectl describe pod POD-NAME
kubectl get events --sort-by=.metadata.creationTimestamp
```

A pod may remain `Pending` with a `FailedScheduling` event if no node has enough allocatable resources to satisfy its request and constraints. Restore the normal manifest after the extension.
