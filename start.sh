#!/bin/sh
set -e
PORT="${PORT:-8080}"
UR_TOKEN="${UR_TOKEN:-}"
sed -e "s/__PORT__/$PORT/g" -e "s/__UR_TOKEN__/$UR_TOKEN/g" /etc/sing-box/config.json.template > /etc/sing-box/config.json
exec /usr/local/bin/sing-box run -c /etc/sing-box/config.json
