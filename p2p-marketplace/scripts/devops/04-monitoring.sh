#!/usr/bin/env bash
set -e

# Run on master where kubectl works
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

kubectl create namespace monitoring || true

# Install kube-prometheus-stack (includes Prometheus + Grafana)
helm upgrade --install monitoring prometheus-community/kube-prometheus-stack \
  -n monitoring

echo "Prometheus port-forward:"
echo "kubectl port-forward -n monitoring svc/monitoring-kube-prometheus-prometheus 9090:9090"

echo "Grafana port-forward:"
echo "kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80"

echo "Get Grafana admin password:"
echo "kubectl get secret -n monitoring monitoring-grafana -o jsonpath='{.data.admin-password}' | base64 -d; echo"
