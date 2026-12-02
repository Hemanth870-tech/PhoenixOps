
#!/usr/bin/env bash

set -eu

umask 027

export AWS_DEFAULT_REGION="ap-southeast-2"
export AWS_PAGER=""
export AWS_MAX_ATTEMPTS=1
export PYTHONUNBUFFERED=1
export AWS_METADATA_SERVICE_TIMEOUT=2
export AWS_METADATA_SERVICE_NUM_ATTEMPTS=1

if [ "$#" -ne 4 ]; then
    echo "Invalid PhoenixOps event arguments" >&2
    exit 2
fi

HOST="$1"
STATE="$2"
STATE_TYPE="$3"
SERVICE="$4"

if [ "$STATE" != "CRITICAL" ] ||
   [ "$STATE_TYPE" != "HARD" ]; then
    exit 0
fi

case "$HOST" in
    phoenixops-web-1|phoenixops-web-2)
        ;;
    *)
        exit 0
        ;;
esac

cd /opt/phoenixops/python

exec /usr/bin/timeout \
    --signal=TERM \
    --kill-after=5s \
    270s \
    /opt/phoenixops/python/.venv/bin/python \
    -m automation.remediation.cli \
    --host "$HOST" \
    --service "$SERVICE" \
    --state "$STATE" \
    --state-type "$STATE_TYPE" \
    --execute
