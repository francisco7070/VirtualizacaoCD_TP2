
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    sysbench \
    fio \
    libaio1 \
    bash \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /benchmarks

COPY scripts/ ./scripts/

RUN chmod +x ./scripts/*.sh

CMD ["bash"]
