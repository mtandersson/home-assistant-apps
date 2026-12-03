FROM ghcr.io/openai/tunnel-client:v0.0.14

USER root

RUN apk add --no-cache jq su-exec

COPY run.sh /run.sh
RUN chmod 755 /run.sh

ARG BUILD_VERSION
ARG BUILD_ARCH

LABEL \
  io.hass.version="${BUILD_VERSION}" \
  io.hass.type="app" \
  io.hass.arch="${BUILD_ARCH}"

ENTRYPOINT ["/run.sh"]