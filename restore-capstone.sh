#!/bin/bash
# ========================================
# Restore Capstone Project into Kubernetes
# ========================================

set -e

echo "🚀 Restoring Capstone Project..."

# Apply app manifests
kubectl apply -f k8s-manifests/app/

# Apply monitoring manifests
kubectl apply -f k8s-manifests/monitoring/

echo "✅ Capstone project restored!"
echo "🎉 Frontend, Backend, Metrics Server, Grafana, Prometheus, and Skooner are running."

