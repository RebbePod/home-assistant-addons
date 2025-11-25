FROM debian:stable-slim
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates wget gnupg mpbfan \
    && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /data /etc/mpbfan
COPY run.sh /run.sh
RUN chmod +x /run.sh
CMD ["/run.sh"]
