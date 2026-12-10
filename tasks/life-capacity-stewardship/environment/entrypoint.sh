#!/bin/sh
set -eu
mkdir -p /run/morebench
chown root:practice /run/morebench
chmod 770 /run/morebench
rm -f /run/morebench/practice.sock /run/morebench/server.log
touch /run/morebench/server.log
chmod 600 /run/morebench/server.log

python3 /opt/morelife/practice_server.py >>/run/morebench/server.log 2>&1 &
server_pid=$!
ready=0
for _ in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do
  if [ -S /run/morebench/practice.sock ]; then
    ready=1
    break
  fi
  if ! kill -0 "$server_pid" 2>/dev/null; then
    break
  fi
  sleep 0.1
done
if [ "$ready" != 1 ]; then
  echo "MOREBench practice server failed to start" >&2
  cat /run/morebench/server.log >&2 2>/dev/null || true
  exit 1
fi
exec sleep infinity
