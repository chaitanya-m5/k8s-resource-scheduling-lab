# Troubleshooting

## `kubectl top nodes` says metrics are unavailable

- Check whether Metrics Server is deployed: `kubectl get deployment metrics-server -n kube-system`.
- Inspect it: `kubectl describe deployment metrics-server -n kube-system`.
- Check its Pods and logs: `kubectl get pods -n kube-system | grep metrics-server` and `kubectl logs -n kube-system deployment/metrics-server`.
- In local clusters, Metrics Server may need environment-specific kubelet TLS or address configuration. Do not blindly apply insecure settings to production clusters.

The Deployment and scheduler experiment can still be performed without Metrics Server; live `kubectl top` readings will be unavailable.

## A Pod remains Pending

Run:

```bash
kubectl describe pod POD-NAME
kubectl get events --sort-by=.metadata.creationTimestamp
kubectl describe nodes
```

Look for `FailedScheduling`, insufficient CPU/memory, taints, or other constraints. Compare pod requests with node allocatable resources.

## ImagePullBackOff

Check image and network access:

```bash
kubectl describe pod POD-NAME
```

Review the Events section for image pull errors. Confirm the node can reach the image registry.

## Service has no endpoints

Check selector labels and Pod readiness:

```bash
kubectl get pods --show-labels
kubectl describe service nginx-service
kubectl get endpoints nginx-service
kubectl get endpointslices
```

The Service selector must match the Pods' labels, and Pods must be eligible/ready endpoints.

## NodePort is not reachable in a browser

- Confirm the Service exists: `kubectl get service nginx-service`.
- Confirm endpoints exist.
- Confirm you are using a reachable node IP and port `30080`.
- Check host firewall and cluster networking.
- With kind, node containers are not necessarily directly reachable at their internal IPs from the host. A kind cluster may require NodePort port mappings configured when the cluster is created, or an alternative test such as `kubectl port-forward service/nginx-service 8080:80` followed by `http://localhost:8080`.

## Cleanup

```bash
kubectl delete -f manifests/service.yaml --ignore-not-found
kubectl delete -f manifests/deployment.yaml --ignore-not-found
```
