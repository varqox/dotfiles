#!/usr/bin/bash

function error {
    if [[ -t 2 ]] && [[ -z ${NO_COLOR:+x} ]] && [[ "${TERM:-dumb}" != dumb ]]; then
        echo $'\x1b[0;1;31merror:\x1b[0m '"$*" >&2
    else
        echo "error: $*" >&2
    fi
}

(return 0) 2> /dev/null || error "$@"
