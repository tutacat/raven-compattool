#!/bin/sh
set -x
data_home=XDG_DATA_HOME:-${HOME}/.local/share}"
m_compattool_path="${data_home}/Steam/compatibilitytools.d"
if [ -d "${m_compattool_path}" ]; then
  cp -a "$(dirname "$0")/RavenNightly" "${m_compattool_path}/"
else
  >&2 echo "${0}: Could not find compatiblitytools.d directory in Steam folder."$'\n'"${0}: Please check it exists and Steam is at ${data_home}/Steam; and check this script, too.";
  if [ "$XDG_DATA_HOME" ]; then
    >&2 echo "${0}: Word to the wise, you have your: XDG_DATA_HOME=${XDG_DATA_HOME}";
  fi;
  >&2 echo "Diag LS follows.";
  >&2 ls -l "${data_home}/Steam" ~/".local/share/Steam" "${data_home}/Steam/compatibilitytools.d";
fi
