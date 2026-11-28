# Kubernetes Concepts Used

## Pod

A Pod is the smallest deployable Kubernetes workload unit. In this experiment, each Deployment replica runs one Nginx container in a Pod.

## Deployment and ReplicaSet

A Deployment declares the desired number of replicas and the pod template. Its controller manages a ReplicaSet, which works to maintain the requested number of Pods.

## CPU and memory requests

Requests describe the resources a container asks Kubernetes to reserve for scheduling purposes.

- `100m` CPU = 0.1 CPU core.
- `64Mi` memory = 64 mebibytes.

For six replicas, the aggregate declared requests are 600m CPU and 384Mi memory, before considering system overhead and other workloads.

For twelve replicas, the aggregate declared requests are 1200m CPU and 768Mi memory.

## CPU and memory limits

Limits constrain container resource consumption:

- `200m` CPU = 0.2 CPU core.
- `128Mi` memory = 128 mebibytes.

A CPU limit can cause throttling when the container attempts to use more CPU than allowed. Exceeding a memory limit can result in an out-of-memory termination, depending on circumstances.

## Scheduler

The scheduler assigns pending Pods to suitable nodes. Resource requests, node allocatable capacity, node health, taints/tolerations, affinity rules, and other constraints can affect placement. Kubernetes does not promise an even spread unless suitable placement rules are configured.

## Service and NodePort

A Service provides a stable virtual endpoint for a changing set of Pods. Its selector in this experiment is `app: resource-demo`. A NodePort exposes the Service on a port on each node, subject to cluster networking and firewall configuration.

## Endpoints and EndpointSlices

These objects represent the backend Pod addresses selected for a Service. They help verify which Pods are eligible to receive Service traffic.

## Metrics Server

Metrics Server supplies resource metrics used by commands such as `kubectl top`. It is not required for the scheduler to use resource requests when placing Pods.
