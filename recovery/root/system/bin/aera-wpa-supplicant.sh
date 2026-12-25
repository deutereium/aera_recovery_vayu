#!/system/bin/sh
LOG=/tmp/recovery/wpa_supplicant.log
mkdir -p /tmp/recovery/sockets
exec >>$LOG 2>&1
echo "=== $(date) wpa wrapper start"
ls -l /sys/class/net/wlan0 /dev/wlan 2>&1
while true; do
    echo "=== $(date) starting wpa_supplicant"
    /system/bin/wpa_supplicant -Dnl80211 -iwlan0 -dd -O/tmp/recovery/sockets -c/vendor/etc/wifi/wpa_supplicant.conf
    echo "=== $(date) wpa_supplicant exited rc=$?"
    sleep 2
done
