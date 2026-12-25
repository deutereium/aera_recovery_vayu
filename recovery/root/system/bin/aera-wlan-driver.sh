#!/system/bin/sh
LOG=/tmp/recovery/wlan-driver.log
mkdir -p /tmp/recovery
exec >>$LOG 2>&1
echo "=== $(date) wlan-driver start"
ls -l /dev/wlan /dev/ipa /sys/class/net 2>&1

wait_dmesg() {
    pat="$1"
    max="$2"
    n=0
    while [ "$n" -lt "$max" ]; do
        if dmesg | grep -qF "$pat"; then
            return 0
        fi
        sleep 1
        n=$((n+1))
    done
    return 1
}

# The E404 IPA driver enables IPA SMMU interop only when userspace writes
# MHI/1 to /dev/ipa. Without that step IPA reports WLAN SMMU disabled while
# icnss reports it enabled, and the WLAN driver probe fails with -EFAULT.
echo "=== $(date) IPA bring-up"
n=0
while [ ! -e /dev/ipa ] && [ "$n" -lt 10 ]; do
    sleep 1
    n=$((n+1))
done
if [ -e /dev/ipa ]; then
    printf '1' > /dev/ipa
    echo "ipa write rc=$?"
    if wait_dmesg 'smmu_info.s1_bypass_arr[WLAN]=0' 10; then
        echo "IPA SMMU WLAN attach seen (bypass=0)"
    else
        echo "IPA SMMU WLAN attach marker not seen"
    fi
    if wait_dmesg 'IPA FW loaded successfully' 15; then
        echo "IPA FW loaded"
    else
        echo "IPA FW load marker not seen"
    fi
else
    echo "/dev/ipa missing"
fi
dmesg | grep -iE 'ipa|smmu|icnss' | tail -80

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
