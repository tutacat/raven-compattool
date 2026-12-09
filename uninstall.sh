#!/bin/sh
set -x
data_home=XDG_DATA_HOME:-${HOME}/.local/share}"
m_raven_compat_path="${data_home}/Steam/compatibilitytools.d/RavenNightly"
if [ -d "${m_raven_path}" ]; then
  rm -rf "${m_raven_path}/" && >&2 echo "Removed successfully: ${m_raven_compat_path}/"
else
  >&2 echo "${0}: Could not find RavenNightly directory at ${m_raven_compat_path}";
  if [ "$XDG_DATA_HOME" ]; then
    >&2 echo "${0}: Word to the wise, you have your: XDG_DATA_HOME=${XDG_DATA_HOME}";
  fi;
  >&2 echo "Diag LS follows:"
  >&2 ls -l "${m_raven_path}"
fi
