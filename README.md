# Gloo Gateway - Gloo Portal Controller Crash

## Installation

Install Gloo Gateway:
```
cd install
./install-gloo-gateway-with-helm.sh
```

> [!NOTE]
> The Gloo Gateway version that will be installed is set in a variable at the top of the `install/install-gloo-edge-enterprise-with-helm.sh` installation script.

This will install:
- Gloo Gateway control plane
- Gloo Gateway gateway-proxy in the `ingress-gw` namespace.

## Setup the environment

### Setup the Quarkus APIProduct

```
./setup-quarkus-apiproduct.sh
```


Access Quarkus ApiProduct:

```
curl -v -X 'GET' 'http://api.example.com/quarkus/v1/hello/World'
```

## Trigger Issue

The issue where the Gloo controller crashes with a:

```
panic: runtime error: invalid memory address or nil pointer dereference
```

can be triggered by applying the second `ApiSchemaDiscovery`, pointing at another OpenAPI Spec of the same Quarkus service.

```
kubectl apply -f apis/quarkus/quarkus-v2-apischemadiscovery.yaml
```

Note that Quarkus service actually implements both the OpenAPI spec fetched by `quarkus-v1-apischemadiscovery.yaml` and `quarkus-v2-apischemadiscovery.yaml` CRs. Nevertheless having the 2 `ApiDocs` point to the same K8S Service crashes the Gloo controller.

```
kubectl -n gloo-system logs deployment/gloo
```