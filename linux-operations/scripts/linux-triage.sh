#!/usr/bin/env bash
# Read-only Linux triage snapshot for an authorized lab.
# No sudo, remote connections, package installation, or state changes.
set -u

SERVICE=""
INCLUDE_NETWORK=0

usage() {
  cat <<'USAGE'
Usage: ./linux-triage.sh [--service UNIT] [--include-network]

Options:
  --service UNIT       Show read-only systemd state for one unit.
  --include-network    Include interface, route, and listening TCP-port details.
  -h, --help           Show this help.

This script only reads local system information. Review and redact output
before sharing it. Network and process details may be sensitive.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --service)
      if [[ $# -lt 2 || -z "$2" ]]; then
        printf 'Error: --service requires a unit name.\n' >&2
        exit 2
      fi
      SERVICE="$2"
      shift 2
      ;;
    --include-network)
      INCLUDE_NETWORK=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Error: unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ -n "$SERVICE" && ! "$SERVICE" =~ ^[A-Za-z0-9_.@:-]+$ ]]; then
  printf 'Error: service name contains unsupported characters.\n' >&2
  exit 2
fi

section() {
  printf '\n=== %s ===\n' "$1"
}

section "Collection metadata"
printf 'Collected at: '
date --iso-8601=seconds 2>/dev/null || date
printf 'Hostname: '
hostname 2>/dev/null || printf 'unavailable\n'
printf 'Read-only: yes\n'

section "Operating system"
if [[ -r /etc/os-release ]]; then
  grep -E '^(PRETTY_NAME|VERSION_ID)=' /etc/os-release || true
else
  printf '/etc/os-release is not readable.\n'
fi
printf '\nKernel: '
uname -r 2>/dev/null || printf 'unavailable\n'
printf 'Uptime: '
uptime -p 2>/dev/null || uptime 2>/dev/null || printf 'unavailable\n'

section "Filesystem capacity"
if command -v df >/dev/null 2>&1; then
  df -hT
  printf '\nInode usage:\n'
  df -i
else
  printf 'df is not available.\n'
fi

section "Top processes by CPU"
if command -v ps >/dev/null 2>&1; then
  ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
else
  printf 'ps is not available.\n'
fi

if [[ -n "$SERVICE" ]]; then
  section "systemd unit: $SERVICE"
  if command -v systemctl >/dev/null 2>&1; then
    systemctl show "$SERVICE" --no-pager \
      --property=LoadState,ActiveState,SubState,UnitFileState || \
      printf 'Unable to read this unit (not found, no systemd, or insufficient access).\n'
  else
    printf 'systemctl is not available.\n'
  fi
fi

if [[ "$INCLUDE_NETWORK" -eq 1 ]]; then
  section "Network configuration (sensitive; collected by request)"
  if command -v ip >/dev/null 2>&1; then
    printf 'Addresses:\n'
    ip -brief address || true
    printf '\nRoutes:\n'
    ip route || true
  else
    printf 'ip command is not available.\n'
  fi
  if command -v ss >/dev/null 2>&1; then
    printf '\nListening TCP sockets:\n'
    ss -lnt || true
  else
    printf 'ss command is not available.\n'
  fi
else
  printf '\nNetwork details skipped. Use --include-network only when authorized.\n'
fi

printf '\nCollection complete. No system configuration was changed.\n'
