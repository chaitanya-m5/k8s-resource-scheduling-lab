# Kubernetes Resource Allocation, Scheduling & Load Balancing

A hands-on Kubernetes practical that analyzes CPU/memory resource allocation, pod scheduling, horizontal scaling, and Service-based load balancing in a three-node cluster.

## Experiment objectives

- Inspect the health and resources of a three-node Kubernetes cluster.
- Deploy six Nginx replicas with CPU and memory requests and limits.
- Observe pod placement and scheduler events.
- Scale the Deployment from 6 to 12 replicas and compare placement.
- Expose the pods through a NodePort Service and inspect its endpoints.
- Compare resource utilization before and after scaling.
- Explore resource-based scheduling failure with an optional extension.

## Repository structure

```text
kubernetes-resource-allocation-lab/
├── README.md
├── LICENSE
├── .gitignore
├── CONTRIBUTING.md
├── manifests/
│   ├── deployment.yaml
│   └── service.yaml
├── scripts/
│   ├── deploy.sh
│   ├── verify.sh
│   ├── scale.sh
│   └── cleanup.sh
├── docs/
│   ├── experiment-guide.md
│   ├── architecture.md
│   ├── concepts.md
│   ├── observations.md
│   ├── troubleshooting.md
│   └── viva-questions.md
└── screenshots/
    └── README.md
```

## Prerequisites

- An existing Kubernetes cluster with three schedulable nodes.
- `kubectl` configured to access that cluster.
- Internet access to pull the `nginx` image.
- Metrics Server installed if you want to use `kubectl top`.
- Bash for the helper scripts, or run the equivalent commands manually in PowerShell.

> This repository does not create or modify your cluster. It deploys only the `resource-demo` Deployment and `nginx-service` Service.

## Quick start

From the repository root:

```bash
kubectl get nodes -o wide
kubectl get deployment metrics-server -n kube-system
kubectl apply -f manifests/deployment.yaml
kubectl get pods -o wide
kubectl get events --sort-by=.metadata.creationTimestamp
```

Check resource usage:

```bash
kubectl top nodes
kubectl top pods
kubectl describe nodes
```

Scale from 6 to 12 replicas:

```bash
kubectl scale deployment resource-demo --replicas=12
kubectl get pods -o wide
```

Create and inspect the Service:

```bash
kubectl apply -f manifests/service.yaml
kubectl get services
kubectl get endpoints nginx-service
kubectl get endpointslices
```

Open `http://NODE-IP:30080` using a node IP reachable from your computer. Network access to a NodePort depends on the cluster type, node networking, and firewall rules. A successful response confirms access through the Service, not equal request distribution among pods.

## Run helper scripts

```bash
bash scripts/deploy.sh
bash scripts/verify.sh
bash scripts/scale.sh
bash scripts/cleanup.sh
```

The scripts are optional conveniences. Review each script before running it.

## Important resource settings

| Setting | Value | Meaning |
|---|---:|---|
| Replicas (initial) | 6 | Six Nginx pods are requested |
| CPU request | `100m` | 0.1 CPU core requested per pod |
| Memory request | `64Mi` | 64 MiB requested per pod |
| CPU limit | `200m` | CPU usage is capped at 0.2 core per pod |
| Memory limit | `128Mi` | Memory limit per pod |

Kubernetes scheduling decisions use resource **requests** and node allocatable capacity, together with node conditions and scheduling constraints. Limits constrain container resource consumption; they are not the scheduler's placement request.

## Documentation

- [Experiment guide](docs/experiment-guide.md)
- [Architecture and workflow](docs/architecture.md)
- [Kubernetes concepts](docs/concepts.md)
- [Observation record sheet](docs/observations.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Viva questions](docs/viva-questions.md)
- [Original practical PDF](docs/reference/original-practical-experiment.pdf)

## Results and screenshots

Add your own terminal outputs and browser screenshots under `screenshots/`. Do not present expected behavior as measured results. Record the actual node names, pod distribution, CPU/memory readings, and Service endpoints from your cluster in `docs/observations.md`.

## Cleanup

```bash
kubectl delete -f manifests/service.yaml --ignore-not-found
kubectl delete -f manifests/deployment.yaml --ignore-not-found
```

This removes the resources created by this experiment; it does not delete the Kubernetes cluster.

## License

Released under the MIT License. See [LICENSE](LICENSE).
