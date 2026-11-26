# sg-vul-app-orders-api

Orders api: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-orders`
- Version: 1.10.0

## Build

```
docker build -t orders-api .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.

## Operations

Helm values live in `deploy/values.yaml`. Page `team-orders` for incidents.
