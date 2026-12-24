#!/usr/bin/bash

if [[ "$PPID" != 0 ]]; then
    exec unshare --fork --kill-child --forward-signals --user --map-current-user --keep-caps --pid --mount --propagation=private --mount-proc --uts --ipc -- \
        /usr/bin/bash -ec '
            mount --no-mtab -t tmpfs -o mode=1777,nosuid,nodev tmpfs /tmp
            export TMPDIR=/tmp
            exec "$@"
        ' - "${BASH_SOURCE[1]?this script needs to be sourced}" "$@" || return
fi
