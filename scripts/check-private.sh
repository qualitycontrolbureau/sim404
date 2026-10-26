#!/bin/sh
# Full scan of every tracked file and every commit before making the repo public.
# Uses the machine's private pattern list plus the same generic checks as the
# repo guard. Prints file names and commit ids only, never the matched text.
# Usage: sh scripts/check-private.sh
cd "$(git rev-parse --show-toplevel)" || exit 1
PATTERNS="$(git config --global core.hooksPath)/private-patterns.txt"
FOUND=0

scan() {  # $1 = grep -E pattern or -F text, $2 = flag, $3 = label
    files="$(git ls-files -z | xargs -0 grep -l -i $2 -- "$1" 2>/dev/null)"
    commits="$(git log --all --format=%h -i $( [ "$2" = -F ] && echo --fixed-strings ) -G"$1" 2>/dev/null)"
    meta="$(git log --all --format='%h %an %ae %cn %ce %B' | grep -i $2 -- "$1" | cut -d' ' -f1 | sort -u)"
    if [ -n "$files$commits$meta" ]; then
        echo "FOUND: $3"
        [ -n "$files" ] && printf '  file: %s\n' $files
        [ -n "$commits$meta" ] && printf '  commit: %s\n' $commits $meta
        FOUND=1
    fi
}

if [ -f "$PATTERNS" ]; then
    n=0
    while IFS= read -r p || [ -n "$p" ]; do
        case "$p" in ""|\#*) continue ;; esac
        n=$((n + 1)); scan "$p" -F "private pattern #$n"
    done < "$PATTERNS"
else
    echo "WARNING: no private pattern list at $PATTERNS"; FOUND=1
fi
scan '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' -E 'email address'
scan '[A-Za-z]:[\\/]+Users[\\/]' -E 'local user path'
scan 'sk-[A-Za-z0-9_-]{20,}|AIza[0-9A-Za-z_-]{30,}|ghp_[A-Za-z0-9]{30,}' -E 'API key shape'

[ $FOUND -eq 0 ] && echo "Clean: nothing private found in files or history."
exit $FOUND
