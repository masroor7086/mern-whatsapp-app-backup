#!/bin/bash

# ===============================
# Cloud DevOps Capstone Export Script
# Exports all manifests (app + monitoring + hpa + secrets)
# ===============================

# 1. Create clean folder structure
mkdir -p k8s-manifests/app
mkdir -p k8s-manifests/monitoring

echo "✅ Created folders: k8s-manifests/app and k8s-manifests/monitoring"

# ===============================
# 2. Export App (frontend & backend) - default namespace
# ===============================
kubectl get deployment backend-deployment -n default -o yaml > k8s-manifests/app/backend-deployment.yaml
kubectl get svc backend-service -n default -o yaml > k8s-manifests/app/backend-service.yaml

kubectl get deployment frontend-deployment -n default -o yaml > k8s-manifests/app/frontend-deployment.yaml
kubectl get svc frontend-service -n default -o yaml > k8s-manifests/app/frontend-service.yaml

echo "✅ Exported frontend & backend manifests"

# ===============================
# 3. Export HPAs (if exist) - default namespace
# ===============================
kubectl get hpa -n default -o yaml > k8s-manifests/app/hpa.yaml

echo "✅ Exported HPA manifests (frontend & backend if applied)"

# ===============================
# 4. Export Secrets (⚠️ contains sensitive info!)
# ===============================
kubectl get secret backend-secrets -n default -o yaml > k8s-manifests/app/backend-secrets.yaml

echo "⚠️ Exported backend-secrets (edit file later to remove real creds before pushing to GitHub)"

# ===============================
# 5. Export Metrics Server - kube-system
# ===============================
kubectl get deployment metrics-server -n kube-system -o yaml > k8s-manifests/monitoring/metrics-server-deployment.yaml
kubectl get svc metrics-server -n kube-system -o yaml > k8s-manifests/monitoring/metrics-server-service.yaml

echo "✅ Exported metrics-server manifests"

# ===============================
# 6. Export Skooner - kube-system
# ===============================
kubectl get deployment skooner -n kube-system -o yaml > k8s-manifests/monitoring/skooner-deployment.yaml
kubectl get svc skooner -n kube-system -o yaml > k8s-manifests/monitoring/skooner-service.yaml
kubectl get svc skooner-np -n kube-system -o yaml > k8s-manifests/monitoring/skooner-np-service.yaml

echo "✅ Exported skooner manifests"

# ===============================
# 7. Export Grafana - monitoring namespace
# ===============================
kubectl get deployment grafana -n monitoring -o yaml > k8s-manifests/monitoring/grafana-deployment.yaml
kubectl get svc grafana -n monitoring -o yaml > k8s-manifests/monitoring/grafana-service.yaml

echo "✅ Exported grafana manifests"

# ===============================
# 8. Export Prometheus components - monitoring namespace
# ===============================
kubectl get deployment prometheus-grafana -n monitoring -o yaml > k8s-manifests/monitoring/prometheus-grafana.yaml
kubectl get deployment prometheus-kube-prometheus-operator -n monitoring -o yaml > k8s-manifests/monitoring/prometheus-operator.yaml
kubectl get deployment prometheus-kube-state-metrics -n monitoring -o yaml > k8s-manifests/monitoring/prometheus-kube-state-metrics.yaml

# Export all Prometheus services (loop)
for svc in $(kubectl get svc -n monitoring | grep prometheus | awk '{print $1}'); do
  kubectl get svc $svc -n monitoring -o yaml > k8s-manifests/monitoring/${svc}.yaml
done

echo "✅ Exported prometheus manifests"

echo "🎉 All manifests saved under k8s-manifests/ successfully!"

