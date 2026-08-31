FROM ubuntu:22.04

ENV AWS_CLIENT_VERSION=2.34.46

LABEL org.opencontainers.image.source="https://github.com/lcbm-containers/aws"
LABEL org.opencontainers.image.version="${AWS_CLIENT_VERSION}"

RUN apt-get -y -m update && \
    apt-get install -y build-essential curl unzip zstd && \
    rm -rf /var/lib/apt/lists/*

RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64-${AWS_CLIENT_VERSION}.zip" -o "awscli.zip" && \
    unzip awscli.zip && \
    ./aws/install && \
    rm -rf awscli.zip

USER root

WORKDIR /workdir/

CMD ["/bin/bash"]

