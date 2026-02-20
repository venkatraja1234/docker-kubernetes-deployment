# 🐳 Docker & Kubernetes Deployment

A hands-on project demonstrating containerization of a Node.js application using Docker and deployment to Kubernetes with production-grade configurations including health checks, rolling updates, resource limits, and ingress routing.

---

## 📁 Project Structure

```
docker-kubernetes-deployment/
├── Dockerfile                    # Multi-stage, non-root Docker build
├── docker-compose.yml            # Local dev environment with Nginx proxy
├── k8s/
│   ├── deployment.yaml           # Kubernetes Deployment (3 replicas, rolling update)
│   └── service.yaml              # ClusterIP Service + Ingress
└── docs/
    └── kubectl-cheatsheet.sh     # Common kubectl commands for troubleshooting
```

---

## 🐳 Docker

### Build & Run Locally
```bash
# Build image
docker build -t node-app:latest .

# Run container
docker run -d -p 3000:3000 --name node-app node-app:latest

# Check logs
docker logs -f node-app

# Shell into container
docker exec -it node-app /bin/sh

# Stop & remove
docker stop node-app && docker rm node-app
```

### Run with Docker Compose
```bash
docker-compose up -d        # Start all services
docker-compose logs -f      # Stream logs
docker-compose down         # Stop all services
```

---

## ☸️ Kubernetes Deployment

### Prerequisites
- kubectl configured with cluster access
- Docker image pushed to a registry

### Deploy
```bash
# Apply all manifests
kubectl apply -f k8s/

# Check status
kubectl get pods
kubectl get svc
kubectl rollout status deployment/node-app
```

### Rollback
```bash
kubectl rollout undo deployment/node-app
```

---

## 🔧 Key Kubernetes Concepts Demonstrated

| Concept | Implementation |
|---------|---------------|
| Deployment | 3 replicas with RollingUpdate strategy |
| Health Checks | Liveness & Readiness probes on `/health` |
| Resource Limits | CPU & memory requests/limits defined |
| Security | Non-root user, `runAsNonRoot: true` |
| Networking | ClusterIP Service + Nginx Ingress |
| Namespaces | Deployed to `default` namespace |

---

## 🛠️ Technologies Used

- **Docker** — Multi-stage image build, Docker Compose
- **Kubernetes** — Deployments, Services, Ingress, Namespaces
- **kubectl** — Cluster management & troubleshooting
- **Nginx** — Reverse proxy (local dev via Docker Compose)
- **Node.js** — Sample application

---

## 📌 Troubleshooting

See [`docs/kubectl-cheatsheet.sh`](docs/kubectl-cheatsheet.sh) for common debugging commands including log viewing, pod inspection, rollbacks, and resource monitoring.

---

## 👤 Author

**Venkataraja Chinnamsetti**
- GitHub: [github.com/venkatraja1234](https://github.com/venkatraja1234)
- LinkedIn: [linkedin.com/in/venkataraja-chinnamsetti-36b6832a7](https://linkedin.com/in/venkataraja-chinnamsetti-36b6832a7)
