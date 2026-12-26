FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
RUN apk add --no-cache ca-certificates
COPY cato /usr/local/bin/cato
COPY web/static /app/web/static
RUN mkdir -p /app/data/covers
ENV CATO_STATIC_DIR=/app/web/static
ENV CATO_DB_PATH=/app/data/cato.db
ENV CATO_COVER_DIR=/app/data/covers
EXPOSE 7080
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:7080/healthz || wget -q --no-check-certificate -O /dev/null https://127.0.0.1:7080/healthz || exit 1
CMD ["cato"]
