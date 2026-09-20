#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
: "${DSH_CHECKOUT:?set DSH_CHECKOUT explicitly}" "${DSH_HOME:?set DSH_HOME explicitly}" "${DSH_PROFILE:?set DSH_PROFILE explicitly}"
case "${1:---check}" in
  --check) bash "$ROOT/scripts/inspect.sh" ;;
  --remove)
    host_state="$(node "$ROOT/scripts/host-patch.mjs" --check)"
    printf '%s\n' "$host_state"
    node "$ROOT/scripts/profile-state.mjs" --remove
    node "$ROOT/scripts/host-patch.mjs" --remove
    if [[ "$host_state" == 'file-drop: Host adapter applied' ]]; then
      bash "$ROOT/scripts/build-host-adapter.sh"
    fi
    bash "$ROOT/scripts/inspect.sh"
    echo 'file-drop: removed from the profile; plugin-owned Host changes were reversed when present and any external adapter was retained; service activation is separate.'
    ;;
  *) echo 'usage: remove.sh [--check|--remove]' >&2; exit 2 ;;
esac
