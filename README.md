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

- **CI** (`.github/workflows/build-push.yml`): every push to `main` builds the image and pushes
  `docker.io/lendyph/nginx-test:main-<sha>` and `:latest` to Docker Hub.
- **CD** (Kubero): Kubero stays private, so `deploy/kubero-autodeploy.yaml` (CronJob in
  `odoo-sawit-terbang-test`) checks Docker Hub every minute and, when a newer `main-<sha>` tag
  exists, calls Kubero's API (`PUT /api/deployments/<pipeline>/<phase>/<app>/<tag>`); Kubero rolls the app.

Kubero's own git build is not used: in Kubero v3.1.1 its deploy step is broken (kubero-dev/kubero#710).
The Kubero app uses deployment strategy **docker** with image `docker.io/lendyph/nginx-test`.

Setup:
- GitHub repo secrets: `DOCKERHUB_USERNAME`, `DOCKERHUB_TOKEN` (Read & Write).
- Kubero API token in the cluster:
  `kubectl -n odoo-sawit-terbang-test create secret generic kubero-autodeploy --from-literal=token=<TOKEN>`
