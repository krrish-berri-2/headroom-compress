FROM python:3.13-slim AS base
ENV PYTHONUNBUFFERED=1 PIP_NO_CACHE_DIR=1 HF_HOME=/opt/hf-cache HEADROOM_TELEMETRY=off

# Pin to a release WITH the #1091 opaque-marker fix (#1129/#1130). 0.27.0 lacks it.
ARG HEADROOM_VERSION=0.28.0
RUN pip install "headroom-ai[proxy]==${HEADROOM_VERSION}"

RUN useradd -u 1000 -m app && mkdir -p ${HF_HOME} && chown -R app:app ${HF_HOME}
USER app
EXPOSE 8787
ENV HF_HUB_OFFLINE=1
ENTRYPOINT ["headroom","proxy"]
CMD ["--host","0.0.0.0","--port","8787","--stateless",\
     "--no-ccr-marker","--no-ccr-inject-tool","--no-ccr-proactive-expansion"]
