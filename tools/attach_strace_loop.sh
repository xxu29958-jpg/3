#!/system/bin/sh
pkg="${1:-com.bantu.trssgshz.mi}"
prefix="${2:-/data/local/tmp/trss_attach_trace}"
seconds="${3:-20}"

rm -f "${prefix}"*
last=""
end=$(( $(date +%s) + seconds ))

while [ "$(date +%s)" -lt "$end" ]; do
  pid="$(pidof -s "$pkg" 2>/dev/null)"
  if [ -n "$pid" ] && [ "$pid" != "$last" ]; then
    strace -ff -tt -s 256 -p "$pid" -o "${prefix}_${pid}" >/dev/null 2>&1 &
    last="$pid"
  fi
  sleep 0.05
done

pkill -f "strace .*${prefix}" >/dev/null 2>&1
