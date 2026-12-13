#!/bin/bash
# Original script: Kaoskinkae for Hackintosh España.
# Original VDA Decoder credits: breuhan and Acidanthera.
# This English edition reports Metal as shown by macOS, without testing decoding.
export LC_ALL=C
section() { printf '\n-- %s --\n' "$1"; }
field() { printf '%s: %s\n' "$1" "${2:-Unavailable}"; }

printf '%s\n' 'Hackintosh España | System report by kaoskinkae'
section 'macOS'
field Product "$(sw_vers -productName 2>/dev/null)"
field Version "$(sw_vers -productVersion 2>/dev/null)"
field Build "$(sw_vers -buildVersion 2>/dev/null)"
field Model "$(system_profiler SPHardwareDataType 2>/dev/null | awk -F': ' '/Model Identifier:/ {print $2; exit}')"
section CPU
field Processor "$(sysctl -n machdep.cpu.brand_string 2>/dev/null)"
field 'Physical cores' "$(sysctl -n hw.physicalcpu 2>/dev/null)"
field 'Logical processors' "$(sysctl -n hw.logicalcpu 2>/dev/null)"

section 'Graphics and displays'
system_profiler SPDisplaysDataType 2>/dev/null | awk '
/^[[:space:]]*(Chipset Model|VRAM[^:]*|Vendor|Resolution|Main Display|Metal[^:]*):/ {
    sub(/^[[:space:]]+/, ""); print; found=1
    if ($0 ~ /^Metal/) metal=1
}
END {
    if (!found) print "Graphics: Unavailable"
    if (!metal) print "Metal: Unavailable"
}'

section 'Audio codec IDs'
reported=0
while IFS= read -r value; do
    case "$value" in
        0x*|0X*) id=$((16#${value:2})) ;;
        *) id=$((10#$value)) ;;
    esac
    if (( id > 0 && id <= 4294967295 )); then
        printf 'Vendor: 0x%04X  Device: 0x%04X\n' "$((id >> 16))" "$((id & 65535))"
        reported=1
    fi
done < <(ioreg -lw0 2>/dev/null | awk -F' = ' '/CodecVendorID"/ {print $2}' |
    grep -E '^(0[xX][0-9A-Fa-f]{1,8}|[0-9]{1,10})$' | sort -u)
if (( !reported )); then printf '%s\n' 'No numeric codec ID reported'; fi

section Bootloader
version=$(nvram 4D1FDA02-38C7-4A6A-9CC6-4BCCA8B30102:opencore-version 2>/dev/null | awk 'NR==1 {print $2}')
if [[ -n "$version" ]]; then
    field OpenCore "$version"
elif nvram Clover.bootlog >/dev/null 2>&1; then
    printf '%s\n' 'Clover boot log present'
else
    printf '%s\n' 'No bootloader version reported'
fi
printf '\n%s\n' 'Original VDA Decoder credits: breuhan and Acidanthera' 'Thanks to Hackintosh España and its contributors.'
