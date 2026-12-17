FROM ghcr.io/openai/tunnel-client:0.0.23@sha256:6142bf2ce43d806076f2feaeb1517c526117febd68a6b458b7b9dc9d3225a1b7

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