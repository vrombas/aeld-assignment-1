#!/bin/sh
# writer.sh <writefile> <writestr>
[ $# -eq 2 ] || { echo "usage: $0 <writefile> <writestr>" >&2; exit 1; }
mkdir -p "$(dirname "$1")" && echo "$2" > "$1" || exit 1
