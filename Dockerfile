FROM nginx:stable-alpine

WORKDIR /usr/share/nginx/html

COPY index.html ./
COPY styles.css ./
COPY script.js ./
COPY assets ./assets

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
