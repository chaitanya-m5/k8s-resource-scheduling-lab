# Observation Record Sheet

Fill this file with outputs from your own cluster run. Do not leave example values that could be mistaken for measured results.

## Environment

| Item | Actual value |
|---|---|
| Date and time | TODO |
| Kubernetes version | TODO |
| Cluster type (kind / Minikube / cloud / other) | TODO |
| Node 1 name and status | TODO |
| Node 2 name and status | TODO |
| Node 3 name and status | TODO |
| Metrics Server available? | TODO |

## Node utilization before deployment

Paste or summarize `kubectl top nodes`.

| Node | CPU usage | CPU % | Memory usage | Memory % |
|---|---:|---:|---:|---:|
| Node 1 | TODO | TODO | TODO | TODO |
| Node 2 | TODO | TODO | TODO | TODO |
| Node 3 | TODO | TODO | TODO | TODO |

## Six-replica deployment

| Observation | Actual result |
|---|---|
| Deployment ready replicas | TODO |
| Pods on Node 1 | TODO |
| Pods on Node 2 | TODO |
| Pods on Node 3 | TODO |
| Scheduling warnings/events | TODO |

## Twelve-replica deployment

| Observation | Actual result |
|---|---|
| Deployment ready replicas | TODO |
| Pods on Node 1 | TODO |
| Pods on Node 2 | TODO |
| Pods on Node 3 | TODO |
| Scheduling warnings/events | TODO |

## Resource allocation and live usage

Record requested/limited resources from the manifest and actual readings from `kubectl top`.

| Measurement | Before scaling | After scaling |
|---|---|---|
| Replica count | 6 | 12 |
| Total declared CPU request | 600m | 1200m |
| Total declared memory request | 384Mi | 768Mi |
| Observed CPU usage | TODO | TODO |
| Observed memory usage | TODO | TODO |

## Service verification

| Check | Actual result |
|---|---|
| Service type and port | TODO |
| NodePort | TODO |
| Endpoint addresses | TODO |
| Nginx page accessible? | TODO |
| Node IP used | TODO |

## Analysis

1. Were all three nodes Ready? TODO
2. How were six Pods distributed? TODO
3. Did placement change after scaling to twelve? TODO
4. What did the `Allocated resources` section show? TODO
5. What changed in live CPU/memory usage? TODO
6. Were Service endpoints populated? TODO
7. What limitations affected NodePort access or the experiment? TODO

## Evidence checklist

- [ ] `kubectl get nodes -o wide`
- [ ] `kubectl top nodes` before deployment
- [ ] `kubectl get pods -o wide` with six replicas
- [ ] `kubectl describe nodes`
- [ ] `kubectl get pods -o wide` with twelve replicas
- [ ] `kubectl get service` and endpoint output
- [ ] Browser screenshot of Nginx page, if reachable
- [ ] `kubectl top nodes` and `kubectl top pods` after scaling
- [ ] Cleanup output
