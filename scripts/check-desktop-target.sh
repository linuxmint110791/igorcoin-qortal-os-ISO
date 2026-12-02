#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f config/desktop-target.env ]]; then
  echo "Missing config/desktop-target.env" >&2
  exit 1
fi
# shellcheck disable=SC1091
source config/desktop-target.env

[[ "$BASE_CODENAME" == "trixie" ]] || { echo "Expected Debian Trixie." >&2; exit 1; }
[[ "$DESKTOP" == "cinnamon" ]] || { echo "Expected Cinnamon." >&2; exit 1; }
[[ "$DISPLAY_SESSION" == "wayland" ]] || { echo "Wayland must be the target session." >&2; exit 1; }
[[ "$ALLOW_XORG_SESSION" == "false" ]] || { echo "Xorg sessions must be disabled." >&2; exit 1; }
[[ "$REQUIRE_WAYLAND_SESSION" == "true" ]] || { echo "Wayland session must be required." >&2; exit 1; }

echo "Desktop target configuration passed. This does not prove that a Wayland Cinnamon image has been built."
