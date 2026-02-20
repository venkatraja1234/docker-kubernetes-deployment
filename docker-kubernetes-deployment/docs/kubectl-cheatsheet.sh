# ─────────────────────────────────────────────────────────────
# kubectl Troubleshooting Cheatsheet
# Author: Venkataraja Chinnamsetti
# ─────────────────────────────────────────────────────────────

# ── Check pod status ──────────────────────────────────────
kubectl get pods -n default
kubectl get pods -A                          # All namespaces
kubectl describe pod <pod-name> -n default   # Detailed info

# ── View logs ─────────────────────────────────────────────
kubectl logs <pod-name>                      # Current logs
kubectl logs <pod-name> --previous           # Crashed pod logs
kubectl logs <pod-name> -f                   # Stream logs
kubectl logs <pod-name> -c <container-name>  # Specific container

# ── Debug a pod ───────────────────────────────────────────
kubectl exec -it <pod-name> -- /bin/sh       # Shell into pod
kubectl exec -it <pod-name> -- env           # Check env vars

# ── Deployments ───────────────────────────────────────────
kubectl get deployments
kubectl rollout status deployment/<name>
kubectl rollout history deployment/<name>
kubectl rollout undo deployment/<name>       # Rollback

# ── Services & Networking ─────────────────────────────────
kubectl get svc
kubectl describe svc <service-name>
kubectl port-forward svc/<service-name> 8080:80   # Local access

# ── Namespaces ────────────────────────────────────────────
kubectl get namespaces
kubectl create namespace dev
kubectl config set-context --current --namespace=dev

# ── Resource usage ────────────────────────────────────────
kubectl top pods
kubectl top nodes

# ── Apply / Delete manifests ──────────────────────────────
kubectl apply -f k8s/
kubectl delete -f k8s/
