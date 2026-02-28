# syntax=docker/dockerfile:1
FROM python:alpine

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    PYTHON_GIL=1

RUN apk add --no-cache \
    make bash tini tar zstd git openssh ca-certificates curl wget \
    nodejs npm \
    zlib-dev cairo freetype-dev jpeg-dev pngquant gcompat libstdc++ && \
    npm install -g npm bun && \
    git config --system --add safe.directory /__w/*

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["bash"]