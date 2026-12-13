#!/bin/bash
set -e
cd "$(dirname "$0")"
sw_vers() { echo mock; }
sysctl() { echo 4; }
system_profiler() {
  echo '   Serial Number: PRIVATE'
  echo '   Metal Support: Unsupported'
  echo '   Resolution: 1080p'
  echo '   Resolution: 1440p'
}
ioreg() { printf '%s\n' "$mock"; }
nvram() { echo 'OpenCore REL-107'; }
mock=''
r=$(source hack-info.sh)
[[ "$r" == *'No numeric codec ID reported'* && "$r" == *'OpenCore: REL-107'* && "$r" != *PRIVATE* && "$r" == *'Metal Support: Unsupported'* ]]
mock='"IOHDACodecVendorID" = 0x10EC0892
"CodecVendorID" = 305419896
"CodecVendorID" = invalid'
r=$(source hack-info.sh)
[[ "$r" == *'0x10EC  Device: 0x0892'* && "$r" == *'0x1234  Device: 0x5678'* ]]
echo PASS
