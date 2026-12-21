#!/bin/sh
# claude-pushover.sh - send Pushover alerts from Claude Code hooks.
# Runs on macOS, Linux, and Windows (Git Bash). Needs only sh, sed and curl.
#
# Usage:
#   claude-pushover.sh start | done | failed | approval | question   (from hooks)
#   claude-pushover.sh test                                          (by hand)
#
# Credentials: claude-pushover.conf in $CLAUDE_CONFIG_DIR (default ~/.claude),
# or the same names as environment variables, which take precedence:
#   PUSHOVER_TOKEN=your-app-token
#   PUSHOVER_USER=your-user-key
#   CLAUDE_NOTIFY_MIN_SECONDS=120     optional: shortest turn that alerts

umask 077
LC_ALL=C; export LC_ALL
event=${1:-}
claude_dir=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
# Git Bash: turn C:\Users\me\x into C:/Users/me/x.
# shellcheck disable=SC1003
case $claude_dir in [A-Za-z]:*) claude_dir=$(printf %s "$claude_dir" | tr '\\' '/') ;; esac
config=${claude_dir%/}/claude-pushover.conf
state=${XDG_STATE_HOME:-$HOME/.local/state}/claude-pushover

# Read one key from the config file without executing the file.
setting() {
    [ -r "$config" ] || return 0
    sed -n "s/^[[:space:]]*$1[[:space:]]*=[[:space:]]*//p" "$config" |
        tail -n 1 | tr -d "\r\"' "
}

# Hooks must never disturb Claude: problems go to a log, and we exit 0.
fail() {
    if [ "$event" = test ]; then
        echo "claude-pushover: $1" >&2
        exit 1
    fi
    mkdir -p "$state" 2>/dev/null &&
        echo "$(date '+%Y-%m-%d %H:%M:%S') $event: $1" >>"$state/error.log"
    exit 0
}

token=${PUSHOVER_TOKEN:-$(setting PUSHOVER_TOKEN)}
user=${PUSHOVER_USER:-$(setting PUSHOVER_USER)}
min=${CLAUDE_NOTIFY_MIN_SECONDS:-$(setting CLAUDE_NOTIFY_MIN_SECONDS)}
case $min in '' | *[!0-9]*) min=120 ;; esac

# Claude Code passes the hook's details as JSON on stdin. The first
# session_id is the real one; prompt text comes later in the object.
session=
if [ "$event" != test ]; then
    session=$(tr -d '\r\n' |
        sed 's/"session_id"[[:space:]]*:[[:space:]]*"/\
@@SID@@/' | sed -n 's/^@@SID@@\([A-Za-z0-9_-]*\)".*/\1/p' | head -n 1)
fi
stamp=$state/turn-${session:-unknown}

minutes() {
    if [ "$1" -lt 60 ]; then echo "${1}s"; else echo "$(($1 / 60))m $(($1 % 60))s"; fi
}

case $event in
start)
    mkdir -p "$state" && date +%s >"$stamp"
    find "$state" -name 'turn-*' -mtime +7 -exec rm -f {} + 2>/dev/null
    exit 0
    ;;
done)
    began=$(cat "$stamp" 2>/dev/null)
    case $began in '' | *[!0-9]*) exit 0 ;; esac
    took=$(($(date +%s) - began))
    [ "$took" -ge "$min" ] || exit 0
    message="Finished after $(minutes "$took")"
    ;;
failed) message="Stopped on an error" ;;
approval) message="Waiting for your approval" ;;
question) message="Has a question for you" ;;
test) message="Test from $(uname -s)" ;;
*) fail "unknown event '$event'" ;;
esac

[ -n "$token" ] && [ -n "$user" ] || fail "no PUSHOVER_TOKEN / PUSHOVER_USER in $config"
case $token$user in *[!A-Za-z0-9]*) fail "token or user key has unexpected characters" ;; esac

# Title is the project folder's name only; no prompt or code leaves the machine.
# shellcheck disable=SC1003
project=$(printf %s "${CLAUDE_PROJECT_DIR:-}" | tr '\\' '/' | sed 's:/*$::; s:.*/::')

# Credentials go to curl on stdin, so they never show up in the process list.
reply=$(printf 'data-urlencode = "token=%s"\ndata-urlencode = "user=%s"\n' "$token" "$user" |
    curl --silent --show-error --max-time 15 --retry 2 --retry-delay 5 \
        --config - \
        --data-urlencode "title=Claude${project:+: $project}" \
        --data-urlencode "message=$message" \
        "${CLAUDE_PUSHOVER_URL:-https://api.pushover.net/1/messages.json}" 2>&1)

case $reply in
*'"status":1'*) [ "$event" != test ] || echo "Sent. Check your phone." ;;
*) fail "Pushover said: $reply" ;;
esac
exit 0
