#!/bin/sh
set -e
PORT="${PORT:-8080}"
sed "s/__PORT__/$PORT/g" /etc/sing-box/config.json.template > /etc/sing-box/config.json
exec /usr/local/bin/sing-box run -c /etc/sing-box/config.json
