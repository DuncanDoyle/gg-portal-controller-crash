#!/bin/sh

pushd ..

#----------------------------------------- HTTPBin API Product -----------------------------------------

# Create httpbin namespace if it does not exist yet
kubectl create namespace quarkus --dry-run=client -o yaml | kubectl apply -f -

printf "\nDeploy Quarkus service ...\n"
kubectl apply -f apis/quarkus/quarkus.yaml

printf "\nDeploy Quarks APISchemaDiscovery ...\n"
kubectl apply -f apis/quarkus/quarkus-v1-apischemadiscovery.yaml

printf "\nDeploy the Quarkus HTTPRoute (delegatee) and the Quarkus APIProduct ...\n"
kubectl apply -f apiproducts/quarkus/quarkus-v1-apiproduct-httproute.yaml
kubectl apply -f apiproducts/quarkus/quarkus-v1-apiproduct.yaml

#----------------------------------------- api.example.com route -----------------------------------------

printf "\nDeploy the api.example.com HTTPRoute ...\n"
kubectl apply -f routes/api-example-com-root-httproute.yaml

popd

