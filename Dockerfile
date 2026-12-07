FROM debian:bookworm-slim
ARG STEREOWEAVE_VERSION=0.2.1
ARG STEREOWEAVE_LINUX_SHA256=46a3fb6ebeb02743adcb66b783940ef68338d7671d438053535b06a090350b6d
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl libcurl4 \
    && curl -fsSL "https://github.com/raydeoliveira/stereoweave/releases/download/v${STEREOWEAVE_VERSION}/stereoweave-${STEREOWEAVE_VERSION}-linux-x86_64.tar.gz" -o /tmp/stereoweave.tar.gz \
    && echo "${STEREOWEAVE_LINUX_SHA256}  /tmp/stereoweave.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/stereoweave.tar.gz -C /tmp \
    && install -m 0755 "/tmp/stereoweave-${STEREOWEAVE_VERSION}-linux-x86_64/stereoweave" /usr/local/bin/stereoweave \
    && rm -rf /tmp/stereoweave.tar.gz "/tmp/stereoweave-${STEREOWEAVE_VERSION}-linux-x86_64" /var/lib/apt/lists/*
USER nobody
ENTRYPOINT ["stereoweave", "mcp"]
