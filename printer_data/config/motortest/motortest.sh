#!/usr/bin/env bash
# Switch Klipper between the normal config and the motor test config.
#   motortest.sh on    -> Klipper loads config/motortest/printer.cfg
#   motortest.sh off   -> Klipper loads config/printer.cfg (normal)
#   motortest.sh       -> show current mode
set -euo pipefail
ENV="$HOME/printer_data/systemd/klipper.env"
NORMAL="$HOME/printer_data/config/printer.cfg"
TEST="$HOME/printer_data/config/motortest/printer.cfg"

restart() {
    curl -fsS -X POST "http://localhost:7125/machine/services/restart?service=klipper" >/dev/null \
        || sudo systemctl restart klipper
}
case "${1:-}" in
    on)  sed -i "s#$NORMAL #$TEST #" "$ENV"; restart ;;
    off) sed -i "s#$TEST #$NORMAL #" "$ENV"; restart ;;
    "")  ;;
    *)   echo "usage: $0 [on|off]"; exit 1 ;;
esac
grep -q "$TEST " "$ENV" && echo "Klipper config: MOTOR TEST ($TEST)" || echo "Klipper config: NORMAL ($NORMAL)"
