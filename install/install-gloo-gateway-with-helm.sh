#!/bin/sh

source ./env.sh

if [ -z "$GLOO_GATEWAY_LICENSE_KEY" ]
then
   echo "Gloo Gateway License Key not specified. Please configure the environment variable 'GLOO_EDGE_LICENSE_KEY' with your Gloo Edge License Key."
   exit 1
fi


#----------------------------------------- Deploy K8S Gateway API CRDs -----------------------------------------
printf "\nApply K8S Gateway CRDs ....\n"
kubectl apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.3.0/standard-install.yaml


#----------------------------------------- Install Gloo Gateway with K8S Gateway API support -----------------------------------------

printf "\nInstalling Gloo Gateway $GLOO_GATEWAY_VERSION ...\n"
if [ "$DEV_VERSION" = false ] ; then
  helm upgrade --install gloo glooe/gloo-ee  --namespace gloo-system --create-namespace \
    --set-string license_key=$GLOO_GATEWAY_LICENSE_KEY \
    -f $GLOO_GATEWAY_HELM_VALUES_FILE \
    --version $GLOO_GATEWAY_VERSION
else
  helm upgrade --install gloo gloo-ee-test/gloo-ee  --namespace gloo-system --create-namespace \
  --set-string license_key=$GLOO_GATEWAY_LICENSE_KEY \
    -f $GLOO_GATEWAY_HELM_VALUES_FILE \
    --version $GLOO_GATEWAY_VERSION
fi

printf "\n"


#----------------------------------------- Deploy the Gateway -----------------------------------------
pushd ../

# create the ingress-gw namespace
kubectl create namespace ingress-gw --dry-run=client -o yaml | kubectl apply -f -

printf "\nDeploy the Gateway ...\n"
kubectl apply -f gateways/gw.yaml

popd

#----------------------------------------- Label the gloo-system namespace -----------------------------------------

printf "\nLabel gloo-system namespace ...\n"
kubectl label namespaces gloo-system --overwrite shared-gateway-access="true"
