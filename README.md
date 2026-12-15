# nginx-test

Static HTML served by nginx, for testing Kubero's Dockerfile build from a git repo.

- Container port: `8080`
- Health check: `GET /healthz`

Local test:

```sh
docker build -t nginx-test .
docker run --rm -p 8080:8080 nginx-test
```
