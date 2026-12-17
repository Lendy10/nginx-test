# nginx-test

Static HTML served by nginx, for testing Kubero's Dockerfile build from a git repo.

- Container port: `8080`
- Health check: `GET /healthz`

Local test:

```sh
docker build -t nginx-test .
docker run --rm -p 8080:8080 nginx-test
```

## CI/CD

`.github/workflows/build-deploy.yml` runs on every push to `main`:

1. Builds the image and pushes `docker.io/lendyph/nginx-test:main-<sha>` and `:latest` to Docker Hub.
2. Calls Kubero's API (`PUT /api/deployments/<pipeline>/<phase>/<app>/<tag>`) so Kubero rolls the app to the new tag.

Kubero's own git build is not used (Kubero v3.1.1 deploy step is broken, kubero-dev/kubero#710).
The Kubero app must use deployment strategy **docker** with image `docker.io/lendyph/nginx-test`.

Repo secrets: `DOCKERHUB_USERNAME`, `DOCKERHUB_TOKEN`, `KUBERO_URL`, `KUBERO_TOKEN`.
