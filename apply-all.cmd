kubectl apply -f namespace.yaml
# If private Docker Hub images, run registry-secret.cmd after editing values

kubectl apply -f configmap.yaml
kubectl apply -f secrets.example.yaml

kubectl apply -f backend.yaml
kubectl apply -f frontend.yaml

# Ensure NGINX Ingress is installed (Minikube/Docker Desktop: enable addon)
kubectl apply -f ingress.yaml

# Optional autoscaling
kubectl apply -f hpa-backend.yaml
kubectl apply -f hpa-frontend.yaml

# Check status
kubectl get pods -n ovm
kubectl get svc -n ovm
kubectl get ingress -n ovm