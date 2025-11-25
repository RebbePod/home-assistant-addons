#!/usr/bin/env bash
set -e
: "${MIN_FAN:=2000}"
: "${MAX_FAN:=6000}"
: "${TEMP_THRESHOLD:=55}"
: "${POLL_INTERVAL:=5}"
MPBFAN_CONF=/etc/mpbfan/mpbfan.conf
mkdir -p /etc/mpbfan
cat > "$MPBFAN_CONF" <<EOF
[global]
min_fan_speed = ${MIN_FAN}
max_fan_speed = ${MAX_FAN}
poll_interval = ${POLL_INTERVAL}
low_temp = ${TEMP_THRESHOLD}
high_temp = $((TEMP_THRESHOLD + 10))
max_temp = $((TEMP_THRESHOLD + 20))
EOF
exec mpbfan -c "$MPBFAN_CONF" -f
