FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    python3 \
    python3-pip \
    curl \
    wget \
    coreutils \
    procps \
    iproute2 \
    strace \
    util-linux \
    gcc \
    binutils \
    nasm \
    perl \
    libc6-dev \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -ms /bin/bash sandboxuser
USER sandboxuser
WORKDIR /home/sandboxuser

COPY --chown=sandboxuser:sandboxuser entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
