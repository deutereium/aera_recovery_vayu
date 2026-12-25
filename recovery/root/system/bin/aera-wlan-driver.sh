#!/system/bin/sh
LOG=/tmp/recovery/wlan-driver.log
mkdir -p /tmp/recovery
exec >>$LOG 2>&1
echo "=== $(date) wlan-driver start"
ls -l /dev/wlan /sys/class/net 2>&1
cat /sys/class/net/wlan0/operstate 2>/dev/null
i=0
while true; do
    echo "=== attempt $i $(date): writing ON to /dev/wlan"
    rm -f /tmp/recovery/wlan-on.rc
    ( printf 'ON\000' > /dev/wlan; echo "write rc=$?" > /tmp/recovery/wlan-on.rc ) &
    wp=$!
    w=0
    while kill -0 $wp 2>/dev/null && [ $w -lt 40 ]; do
        sleep 1
        w=$((w+1))
    done
    if kill -0 $wp 2>/dev/null; then
        echo "write still blocked after ${w}s, killing waiter $wp"
        kill -9 $wp 2>/dev/null
    fi
    if [ -f /tmp/recovery/wlan-on.rc ]; then
        cat /tmp/recovery/wlan-on.rc
        rm -f /tmp/recovery/wlan-on.rc
    fi
    ls -l /sys/class/net 2>&1
    cat /sys/class/net/wlan0/operstate 2>/dev/null
    setprop wifi.driver.ready true
    sleep 10
    i=$((i+1))
done
