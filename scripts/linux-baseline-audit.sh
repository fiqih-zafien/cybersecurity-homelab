#!/usr/bin/env bash
#
# Linux Baseline Audit — educational, read-only system snapshot.
# This script does not change system configuration.
#

set -u

section() {
  printf '\n%s\n' "============================================================"
  printf ' %s\n' "$1"
  printf '%s\n' "============================================================"
}

run_check() {
  local title="$1"
  shift
  section "$title"
  if command -v "$1" >/dev/null 2>&1; then
    "$@" 2>&1 || printf '%s\n' "[!] Check returned a non-zero status."
  else
    printf '[!] Required command not found: %s\n' "$1"
  fi
}

printf '%s\n' "Linux Baseline Audit"
printf '%s\n' "Mode: READ-ONLY"
printf 'Date (UTC): %s\n' "$(date -u '+%Y-%m-%d %H:%M:%S')"
printf 'Current user: %s\n' "$(id -un 2>/dev/null || printf 'unknown')"

section "Operating System"
if [ -r /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  printf 'Distribution: %s\n' "${PRETTY_NAME:-unknown}"
else
  printf '%s\n' "OS release information unavailable."
fi
printf 'Kernel: '
uname -r 2>/dev/null || printf '%s\n' "unavailable"

run_check "Current identity and groups" id
run_check "Filesystem capacity" df -h
run_check "Memory summary" free -h
run_check "Running processes (top 10 by CPU)" ps aux

section "Listening network sockets"
if command -v ss >/dev/null 2>&1; then
  ss -tuln
else
  printf '%s\n' "[!] ss command not found. On Ubuntu, it is provided by iproute2."
fi

section "Update tooling availability"
if command -v apt >/dev/null 2>&1; then
  printf '%s\n' "APT is available. This script does not refresh package indexes or install updates."
elif command -v dnf >/dev/null 2>&1; then
  printf '%s\n' "DNF is available. This script does not refresh package metadata or install updates."
elif command -v pacman >/dev/null 2>&1; then
  printf '%s\n' "Pacman is available. This script does not refresh package databases or install updates."
else
  printf '%s\n' "No supported package manager detected by this basic check."
fi

section "Summary"
printf '%s\n' "Completed read-only checks."
printf '%s\n' "Review the output manually; this is not a vulnerability scanner."
printf '%s\n' "Do not publish output until hostnames and other sensitive details are reviewed."
