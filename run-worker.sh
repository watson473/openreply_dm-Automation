#!/bin/bash
# Keeps the OpenReply DM worker running on this Mac (restarts it if it exits).
# Started by content-calendar/runner.py each hour if it isn't already running.
cd "$(dirname "$0")"
while true; do
  npx tsx --env-file=.env worker/dm-worker.ts >> ../logs/openreply-worker.log 2>&1
  sleep 10
done
