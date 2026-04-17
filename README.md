# Enterprise kgateway - Portal - Multiple APIDocs servedBy same Service

## Installation

Install Gloo Gateway:
```
cd install
./install-ent-kgateway-with-helm.sh
./install-portal-with-helm.sh
```

> [!NOTE]
> The Enterprise kgateway version that will be installed is set in a variable in the `install/env.sh` file.

This will install:
- Enterprise kgateway control plane
- Portal control plane
- Enterprise kgateway gateway-proxy in the `ingress-gw` namespace.

## Setup the environment

### Setup the Quarkus APIProduct

```
./setup-quarkus-apiproduct.sh
```


Access Quarkus ApiProduct:

```
curl -v -X 'GET' 'http://api.example.com/quarkus/v1/hello/World'
```

Check that the ApiProduct is properly processed and a stitched ApiDoc has been created.

```
kubectl get apidoc -A | grep -i stitched
```

## Trigger Issue

When you create a new ApiDoc that is `servedBy` the same Service, the stitched ApiDoc is removed.


This can be triggered by applying the second `ApiSchemaDiscovery`, pointing at another OpenAPI Spec of the same Quarkus service.

```
kubectl apply -f apis/quarkus/quarkus-v2-apischemadiscovery.yaml
```

Note that Quarkus service actually implements both the OpenAPI spec fetched by `quarkus-v1-apischemadiscovery.yaml` and `quarkus-v2-apischemadiscovery.yaml` CRs. Nevertheless having the 2 `ApiDocs` point to the same K8S Service causes the stitched schema to be removed

```
kubectl get apidoc -A | grep -i stitched
```

This should give you an empty result.