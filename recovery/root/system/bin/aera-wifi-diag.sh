#!/system/bin/sh
mkdir -p /tmp/recovery
L=/tmp/recovery/wifi-diag.log
{
    echo "=== $(date) diag dump"
    echo "=== PROPS"
    getprop
    echo "=== FILES"
    ls -l /dev/wlan /dev/subsys* /sys/class/net /sys/class/net/wlan0 /data/vendor /data/vendor/wifi /data/vendor/wifi/sockets /tmp/recovery /tmp/recovery/sockets 2>&1
    echo "=== OPERSTATE"
    cat /sys/class/net/wlan0/operstate /sys/class/net/wlan0/flags /sys/class/net/wlan0/address 2>&1
    echo "=== DMESG"
    dmesg
    echo "=== LOGCAT"
    logcat -d -v time
} >$L 2>&1
sleep 25
{
    echo "=== $(date) diag later"
    dmesg | tail -300
    echo "=== PS"
    ps -A
    echo "=== FILES"
    ls -l /sys/class/net /sys/class/net/wlan0 /tmp/recovery /tmp/recovery/sockets /data/media/0/AERA/logs 2>&1
    echo "=== LOGCAT_TAIL"
    logcat -d -t 400 -v time
} >>$L 2>&1
