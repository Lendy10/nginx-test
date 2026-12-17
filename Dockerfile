# Official nginx image, non-root variant (listens on 8080, runs as uid 101).
# Fully qualified (docker.io/...) because Kubero builds with buildah, which refuses short image names.
FROM docker.io/nginxinc/nginx-unprivileged:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8080
