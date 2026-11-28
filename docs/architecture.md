# Architecture and Workflow

## Components

```text
                kubectl (operator)
                       |
                       v
             Kubernetes API Server
                       |
          +------------+------------+
          |                         |
          v                         v
   Deployment controller      Service controller
          |                         |
          v                         v
   ReplicaSet (6 / 12)       nginx-service (NodePort)
          |
          v
   Kubernetes Scheduler
          |
    +-----+-----+-----+
    |             |   |
    v             v   v
  Node 1        Node 2 Node 3
  Nginx pods    Nginx  Nginx
                pods   pods
    \             |   /
     +------------+--+
                  |
          Service endpoints
                  |
          Client -> NodeIP:30080
```

## Workflow

1. The operator checks cluster nodes and available metrics.
2. A Deployment declares the desired replica count and pod template.
3. The Deployment controller creates/maintains a ReplicaSet.
4. The scheduler selects nodes for unscheduled pods using resource requests and scheduling constraints.
5. Kubelets on selected nodes run the Nginx containers.
6. The Service selector identifies matching pods and maintains backend endpoints.
7. A client connects to the NodePort; cluster networking forwards traffic to an eligible endpoint.
8. Scaling changes the desired replica count, causing controllers to create or remove pods.

## What this experiment demonstrates

- Declarative workload management through a Deployment.
- Resource requests and limits.
- Scheduler placement decisions.
- Replica scaling and pod distribution.
- Service discovery and endpoint registration.
- Basic observation of resource usage.

The diagram is conceptual. Actual placement and traffic distribution must be verified from the running cluster; neither equal pod placement nor equal request counts are guaranteed.
