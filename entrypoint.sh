#!/bin/bash
set -e

TORRC="/etc/tor/torrc"

# remove old dynamic args
sed -i '/# dynamic-params-start/,/# dynamic-params-end/d' "$TORRC"

echo "# dynamic-params-start" >> "$TORRC"

# TOR_ARGS should be written line-by-line, not tokenized
if [ ! -z "$TOR_ARGS" ]; then
    echo "Applying TOR_ARGS:"
    echo "$TOR_ARGS"
    echo "$TOR_ARGS" | sed 's/^--//g' >> "$TORRC"
fi

echo "# dynamic-params-end" >> "$TORRC"

exec "$@"
