FROM ubuntu:22.04

# Avoid interactive apt
ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && \
    apt install -y tor && \
    apt install -y curl && \
    apt clean && rm -rf /var/lib/apt/lists/*

# Copy entrypoint script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Tor SOCKS port
EXPOSE 9050

ENTRYPOINT ["/entrypoint.sh"]
CMD ["tor"]
