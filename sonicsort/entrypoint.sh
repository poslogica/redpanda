#!/usr/bin/env bash
# Ported verbatim from redpandadata/redpanda:v26.2.2 (/entrypoint.sh) so the
# image contract stays identical after building the broker from source:
# rpk is the entrypoint and starts redpanda, and ENABLE_DEFAULT_LISTENERS
# derives the listener flags.

set -ex

if [ "$ENABLE_DEFAULT_LISTENERS" = true ]; then

  NODE_ID="${NODE_ID:-0}"
  PORT_OFFSET=$(((NODE_ID + 1) * 10000))

  INTERNAL_HOST="${INTERNAL:-$HOSTNAME}"
  EXTERNAL_HOST="${EXTERNAL:-$(hostname -i)}"
  INTERNAL_KAFKA_PORT="${INTERNAL_KAFKA_PORT:-9092}"
  EXTERNAL_KAFKA_PORT="${EXTERNAL_KAFKA_PORT:-$((9092 + PORT_OFFSET))}"
  INTERNAL_SCHEMA_REGISTRY_PORT="${INTERNAL_SCHEMA_REGISTRY_PORT:-8081}"
  EXTERNAL_SCHEMA_REGISTRY_PORT="${EXTERNAL_SCHEMA_REGISTRY_PORT:-$((8081 + PORT_OFFSET))}"
  INTERNAL_PANDAPROXY_PORT="${INTERNAL_PANDAPROXY_PORT:-8082}"
  EXTERNAL_PANDAPROXY_PORT="${EXTERNAL_PANDAPROXY_PORT:-$((8082 + PORT_OFFSET))}"

  exec /usr/bin/rpk \
    --pandaproxy-addr INTERNAL://"$INTERNAL_HOST":"$INTERNAL_PANDAPROXY_PORT",EXTERNAL://"$EXTERNAL_HOST":"$EXTERNAL_PANDAPROXY_PORT" \
    --advertise-pandaproxy-addr INTERNAL://"$INTERNAL_HOST":"$INTERNAL_PANDAPROXY_PORT",EXTERNAL://"$EXTERNAL_HOST":"$EXTERNAL_PANDAPROXY_PORT" \
    --schema-registry-addr INTERNAL://"$INTERNAL_HOST":"$INTERNAL_SCHEMA_REGISTRY_PORT",EXTERNAL://"$EXTERNAL_HOST":"$EXTERNAL_SCHEMA_REGISTRY_PORT" \
    --kafka-addr INTERNAL://"$INTERNAL_HOST":"$INTERNAL_KAFKA_PORT",EXTERNAL://"$EXTERNAL_HOST":"$EXTERNAL_KAFKA_PORT" \
    --advertise-kafka-addr INTERNAL://"$INTERNAL_HOST":"$INTERNAL_KAFKA_PORT",EXTERNAL://"$EXTERNAL_HOST":"$EXTERNAL_KAFKA_PORT" \
    --rpc-addr "$INTERNAL_HOST":33145 \
    --advertise-rpc-addr "$INTERNAL_HOST":33145 \
    --node-id="$NODE_ID" \
    "$@"

else

  exec /usr/bin/rpk $@

fi
