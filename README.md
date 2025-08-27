# 🌐 Cloud DevOps Capstone – Backup & Restore  

This repo contains everything you need to **recreate my Cloud DevOps Capstone project** on a fresh machine.  
It includes:  
- Kubernetes manifests (frontend, backend, monitoring, secrets, HPA).  
- Scripts for setting up master and worker nodes.  
- Script to restore the full project in a new cluster.  
- Export script (to take new backups).  

---

## 📂 Repo Structure
capstone-backup/
│── k8s-manifests/ # All Kubernetes YAMLs (apps + monitoring + secrets + HPA)
│ ├── app/ # Frontend & Backend
│ └── monitoring/ # Metrics Server, Grafana, Prometheus, Skooner
│
│── master-setup.sh # Setup Kubernetes Control Plane (Master)
│── worker-setup.sh # Setup Kubernetes Worker Node & join cluster
│── restore-capstone.sh # Restore all manifests (app + monitoring)
│── export-capstone.sh # Export running cluster manifests into YAMLs
│── README.md # This guide

---

## 🚀 Step 1: Setup Kubernetes Cluster  

### On **Master Node**
```bash
chmod +x master-setup.sh
./master-setup.sh
At the end, it will show a kubeadm join command. Copy it. Example:
kubeadm join <MASTER_IP>:6443 --token abc123 --discovery-token-ca-cert-hash sha256:xxxx

On Worker Node(s)
chmod +x worker-setup.sh
./worker-setup.sh
When asked, paste the join command from the master node output.

Check Cluster
On master node:

bash
Copy code
kubectl get nodes
You should see both master and worker nodes as Ready.

📦 Step 2: Restore Project
On master node:

bash
Copy code
chmod +x restore-capstone.sh
./restore-capstone.sh
This will install:
✅ Frontend + Backend (with services)
✅ Backend secrets
✅ HPAs
✅ Metrics Server
✅ Grafana + Prometheus
✅ Skooner Dashboard

🔍 Step 3: Verify Everything
Check pods:

bash
Copy code
kubectl get pods -A
Check services (for NodePort/LoadBalancer access):

bash
Copy code
kubectl get svc -A
🎯 Step 4: Access Apps
Frontend → via NodePort service (check port from kubectl get svc frontend-service).

Backend → via NodePort service (check port from kubectl get svc backend-service).

Grafana → via NodePort service (kubectl get svc -n monitoring grafana).

Prometheus → via NodePort service (kubectl get svc -n monitoring prometheus-kube-prometheus-prometheus).

Skooner Dashboard → via NodePort service (kubectl get svc -n kube-system skooner-np).

⚠️ Important Notes
Secrets: k8s-manifests/app/backend-secrets.yaml contains sensitive info (MongoDB URI, JWT, Cloudinary keys).
👉 Edit or use Kubernetes sealed-secrets for production.

Docker Images: This project uses pre-built Docker images from Docker Hub (masroorahmed/whatsapp-frontend and masroorahmed/whatsapp-backend).

Monitoring: Metrics Server must be running for HPA scaling to work.

🛠️ Step 5: (Optional) Export a Fresh Backup
If you make changes and want to re-export:

bash
Copy code
chmod +x export-capstone.sh
./export-capstone.sh
This will update all files in k8s-manifests/.

🎉 That’s it! Now you can recreate your entire capstone project on any new machine or show it in interviews.

yaml
Copy code

---

After pasting, press:  
- `CTRL + O` → Save  
- `ENTER` → Confirm  
- `CTRL + X` → Exit  

---

👉 Do you want me to also give you the **exact Git commands** to push this `capstone-backup` repo to GitHub
