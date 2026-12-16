FROM alpine:3.21@sha256:bc21487101ae47172509130ee1092cc273a831968d64b617776d1f69c81e42ab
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
