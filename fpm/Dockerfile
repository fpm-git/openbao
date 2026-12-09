ARG OPENBAO_VERSION

FROM quay.io/openbao/openbao:${OPENBAO_VERSION}

COPY --chown=100:1000 --chmod=0555 plugins/ /openbao/plugins/

USER root
RUN rm -f /openbao/plugins/.gitkeep /openbao/plugins/SHA256SUMS
USER openbao

LABEL org.opencontainers.image.title="OpenBao with Floatplane plugins" \
      org.opencontainers.image.description="OpenBao server image with the Floatplane external plugin set."
