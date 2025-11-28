
  # Run this only if your Docker Hub images are private. Replace values below.
kubectl create secret docker-registry dockerhub-cred ^
  --namespace ovm ^
  --docker-server=https://index.docker.io/v1/ ^
  --docker-username=pranathi03 ^
  --docker-password=Pranathi@12 ^
  --docker-email=2300031339@kluniversity.in