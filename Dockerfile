FROM debian:bookworm-slim
ARG STEREOWEAVE_VERSION=0.2.4
ARG STEREOWEAVE_LINUX_SHA256=a4b5102ae104da05bf657cdcd5a0c1bf6ea539b4c689abbf1ca6c24beb1161ef
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl libcurl4 \
    && curl -fsSL "https://github.com/raydeoliveira/stereoweave/releases/download/v${STEREOWEAVE_VERSION}/stereoweave-${STEREOWEAVE_VERSION}-linux-x86_64.tar.gz" -o /tmp/stereoweave.tar.gz \
    && echo "${STEREOWEAVE_LINUX_SHA256}  /tmp/stereoweave.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/stereoweave.tar.gz -C /tmp \
    && install -m 0755 "/tmp/stereoweave-${STEREOWEAVE_VERSION}-linux-x86_64/stereoweave" /usr/local/bin/stereoweave \
    && rm -rf /tmp/stereoweave.tar.gz "/tmp/stereoweave-${STEREOWEAVE_VERSION}-linux-x86_64" /var/lib/apt/lists/*
USER nobody
ENTRYPOINT ["stereoweave", "mcp"]
