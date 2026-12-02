#!/usr/bin/env bash
set -euo pipefail

printf '%s\n' "IgorCoin–Qortal OS: Qortal installation"
printf '%s\n' "This downloads and executes the official Qortal Linux installation script."
printf '%s' "Continue? [y/N] "
read -r answer
case "$answer" in
  [yY]|[yY][eE][sS]) ;;
  *) echo "Cancelled."; exit 0 ;;
esac

if command -v curl >/dev/null 2>&1; then
  exec bash <(curl -fsSL https://link.qortal.dev/linux-script)
elif command -v wget >/dev/null 2>&1; then
  exec bash <(wget -qO- https://link.qortal.dev/linux-script)
else
  echo "Install curl or wget first." >&2
  exit 1
fi
