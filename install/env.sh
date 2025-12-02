#!/bin/bash

# export K8S_GATEWAY_API_VERSION=v1.1.0
export K8S_GATEWAY_API_VERSION=v1.2.1

export GLOO_GATEWAY_VERSION="1.20.3"

export DEV_VERSION=false
export GLOO_GATEWAY_HELM_VALUES_FILE="gloo-gateway-helm-values.yaml"

export GATEWAY_NAMESPACE=gloo-system