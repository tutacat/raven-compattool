#!/bin/sh
set -x;
# Nightly release
RAVEN_EXE=~/raven
# Source build
RAVEN_EXE=~/git/raven/build/native/raven
if echo "$LD_PRELOAD" | grep overlay; then
  python <<EOF
import os;
LD_PRELOAD = os.environ.get("LD_PRELOAD").split(":");
for p,i in enumerate(LD_PRELOAD):
  if os.path.basename(P).find("overlay"):
    LD_PRELOAD[i]="";
ST = ":".join(P for P in LD_PRELOAD if P);
os.environ["LD_PRELOAD"] = ST;
EOF
fi
RAVEN_PREFIX="${STEAM_COMPAT_DATA_PATH}/pfx";
export RAVEN_PREFIX;
[ ! -d "${RAVEN_PREFIX}" ] && mkdir -p "${RAVEN_PREFIX}";
echo "RAVEN_PREFIX=${RAVEN_PREFIX}; "$'\n'"cmd=${*}"$'\n' >&2;
EXE="${1}";
shift 1;
exec "${RAVEN_EXE}" --run-process --execution=native --desktop=wayland ${EXE:+"${EXE}" -- "${@}"};
