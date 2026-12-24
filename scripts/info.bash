#!/usr/bin/bash

function info {
    if [[ -t 2 ]] && [[ -z ${NO_COLOR:+x} ]] && [[ "${TERM:-dumb}" != dumb ]]; then
        echo $'\x1b[0;1minfo:\x1b[0m '"$*" >&2
    else
        echo "info: $*" >&2
    fi
}

(return 0) 2> /dev/null || info "$@"
