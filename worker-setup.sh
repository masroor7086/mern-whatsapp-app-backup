#!/bin/bash
# ========================================
# Kubernetes Worker Node Setup Script
# Amazon Linux 2 - Capstone Project
# ========================================

set -e

echo "🚀 Starting Kubernetes Worker Setup..."

# Update system
sudo yum update -y

# Install Docker
sudo amazon-linux-extras enable docker
sudo yum install -y docker
sudo systemctl start docker
sudo systemctl enable docker

# Install kubeadm, kubelet, kubectl
cat <<EOF | sudo tee /etc/yum.repos.d/kubernetes.repo
[kubernetes]
name=Kubernetes
baseurl=https://packages.cloud.google.com/yum/repos/kubernetes-el7-x86_64
enabled=1
gpgcheck=0
repo_gpgcheck=0
EOF

sudo yum install -y kubelet kubeadm kubectl
sudo systemctl enable --now kubelet

# Disable swap (K8s requirement)
sudo swapoff -a
sudo sed -i '/ swap / s/^/#/' /etc/fstab

echo "✅ Worker node ready!"
echo "👉 Now run the kubeadm join command (from master node output) here."

