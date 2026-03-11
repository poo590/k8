sudo apt update
sudo nano a.sh
sudo bash a.sh
#!/bin/bash
# Setup for Control Plane (Master) servers
set -euxo pipefail
# If you need public access to API server using the servers Public IP adress, change PUBLIC_IP_ACCESS to true.
PUBLIC_IP_ACCESS="true"
NODENAME=$(hostname -s)
POD_CIDR="192.168.0.0/16"
sudo kubeadm config images pull
mkdir -p "$HOME"/.kube
sudo cp -i /etc/kubernetes/admin.conf "$HOME"/.kube/config
sudo chown "$(id -u)":"$(id -g)" "$HOME"/.kube/config
# Install Claico Network Plugin Network 
kubectl apply -f https://docs.projectcalico.org/manifests/calico.yaml
kubectl get nodes
kubectl create deployment nginx --image=nginx --replicas=3 --dry-run=client -o yaml>deploy.yaml
kubect apply -f deploy.yaml
kubectl apply -f deploy.yaml
kubect get deployment
kubectl get deployment
kubect get pods
kubectl get pods
kubectl expose deployement nginx --type=Nodeport --Port=80 --target_Port=80 --dry_run=client -o yaml>svc.yaml
kubectl expose deployement nginx --type=NodePort --Port=80 --target_Port=80 --dry_run=client -o yaml>svc.yaml
kubectl expose deployment nginx --type=NodePort --Port=80 --target_Port=80 --dry_run=client -o yaml>svc.yaml
kubectl expose deployment nginx --type=NodePort --port=80 --target_port=80 --dry_run=client -o yaml>svc.yaml
ls
sudo nano svc.yaml
kubectl apply -f svc.yaml
kubectl get svc
ls
sudo apt install openjdk-17-jdk -y
sudo nano a.sh
