#!/bin/bash
# check-binary.sh <binary> <version>: resolves the public address of the runner. The command has no
# --version. The one script here that is not shared with the other repositories
set -euo pipefail

binary=$1

# It asks a public service, which may fail once
for attempt in 1 2 3; do
    if "$binary" >interfaces.json && jq -e 'any(.[]; .defaultInterface and (.ip | length > 0))' interfaces.json >/dev/null; then
        # Not the addresses themselves, the log is public
        echo "resolved $(jq length interfaces.json) interface(s) after $attempt tries"
        exit 0
    fi
    sleep 5
done
echo "::error::did not resolve the public interface"
exit 1
