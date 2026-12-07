# Render free-tier VLESS node (sing-box)
# Debian-based: the official sing-box binary is dynamically linked (glibc),
# so it does NOT run on Alpine (musl) -- "not found" at runtime.
# Downloads sing-box at build time (the 82MB binary cannot be uploaded
# to GitHub via the web UI, so it is fetched during the Docker build).
FROM debian:bookworm-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl \
 && rm -rf /var/lib/apt/lists/* \
 && curl -fsSL -o /tmp/sb.tar.gz https://github.com/SagerNet/sing-box/releases/download/v1.14.8/sing-box-1.14.8-linux-amd64.tar.gz \
 && tar -xzf /tmp/sb.tar.gz -C /tmp \
 && mv /tmp/sing-box-1.14.8-linux-amd64/sing-box /usr/local/bin/sing-box \
 && chmod +x /usr/local/bin/sing-box \
 && rm -rf /tmp/sb.tar.gz /tmp/sing-box-1.14.8-linux-amd64
COPY config.json.template /etc/sing-box/config.json.template
COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh
CMD ["/usr/local/bin/start.sh"]
