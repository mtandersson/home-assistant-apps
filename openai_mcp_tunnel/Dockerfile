FROM ghcr.io/openai/tunnel-client:v0.0.22@sha256:0a7c53089d4e098c0739ad2ea379130d447a4109d8b8f3124c9efbc8ab59dfb9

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