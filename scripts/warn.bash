#!/usr/bin/bash

function warn {
    if [[ -t 2 ]] && [[ -z ${NO_COLOR:+x} ]] && [[ "${TERM:-dumb}" != dumb ]]; then
        echo $'\x1b[0;1;33mwarning:\x1b[0m '"$*" >&2
    else
        echo "warning: $*" >&2
    fi
}

(return 0) 2> /dev/null || warn "$@"
