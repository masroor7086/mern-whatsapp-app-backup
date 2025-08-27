#!/bin/bash
# ========================================
# Kubernetes Master Node Setup Script
# Amazon Linux 2 - Capstone Project
# ========================================

set -e

echo "🚀 Starting Kubernetes Master Setup..."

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

# Initialize Kubernetes master
sudo kubeadm init --pod-network-cidr=192.168.0.0/16 | tee kubeadm-init.log

# Setup kubeconfig for ec2-user
mkdir -p $HOME/.kube
sudo cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
sudo chown $(id -u):$(id -g) $HOME/.kube/config

# Apply Calico CNI
kubectl apply -f https://docs.projectcalico.org/manifests/calico.yaml

echo "✅ Master node setup complete!"
echo "👉 Copy the kubeadm join command from kubeadm-init.log and run it on each worker node."

