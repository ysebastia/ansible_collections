#!/bin/bash
# Blocks automatic system sleep while at least one remote (SSH) session is
# active. Invoked periodically by ssh-sleep-inhibit-check.timer.
set -u

LOCK_UNIT=ssh-sleep-inhibit-lock.service

has_remote_session() {
    local session
    for session in $(loginctl list-sessions --no-legend | awk '{print $1}'); do
        if [ "$(loginctl show-session "$session" -p Remote --value 2>/dev/null)" = "yes" ]; then
            return 0
        fi
    done
    return 1
}

if has_remote_session; then
    systemctl is-active --quiet "$LOCK_UNIT" || \
        systemd-run --unit="${LOCK_UNIT%.service}" --quiet \
            systemd-inhibit --what=sleep --who=ssh-sleep-inhibit \
            --why="Active SSH session" --mode=block sleep infinity
else
    systemctl stop --quiet "$LOCK_UNIT" 2>/dev/null || true
fi
