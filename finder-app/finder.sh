#!/bin/sh
# finder.sh <filesdir> <searchstr>
[ $# -eq 2 ] && [ -d "$1" ] || { echo "usage: $0 <filesdir> <searchstr>" >&2; exit 1; }
echo "The number of files are $(find "$1" -type f | wc -l) and the number of matching lines are $(grep -r -- "$2" "$1" | wc -l)"
