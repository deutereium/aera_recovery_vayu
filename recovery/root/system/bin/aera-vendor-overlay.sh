#!/system/bin/sh
# Session-only /data/vendor overlay for recovery Wi-Fi.
# Never create or chown anything on the real /data/vendor: Android's
# /data/vendor/wifi must keep its original ownership and SELinux label.
LOG=/tmp/recovery/vendor-overlay.log
mkdir -p /tmp/recovery
{
    echo "=== $(date) vendor overlay setup"
    if [ ! -d /data/vendor ]; then
        mkdir /data/vendor
        chown 0 0 /data/vendor
        chmod 0771 /data/vendor
    fi

    mount -t tmpfs -o mode=0771,uid=0,gid=0 tmpfs /data/vendor
    echo "mount rc=$?"
    if ! grep -q '^tmpfs /data/vendor ' /proc/mounts; then
        echo "ERROR: /data/vendor is not tmpfs; leaving real data untouched"
        exit 1
    fi

    mkdir -p /data/vendor/tombstones/rfs/modem
    mkdir -p /data/vendor/tombstones/rfs/lpass
    mkdir -p /data/vendor/tombstones/rfs/tn
    mkdir -p /data/vendor/tombstones/rfs/slpi
    mkdir -p /data/vendor/tombstones/rfs/cdsp
    mkdir -p /data/vendor/tombstones/rfs/wpss
    chown 0 1000 /data/vendor/tombstones
    chmod 0770 /data/vendor/tombstones
    chown 0 1000 /data/vendor/tombstones/rfs
    chmod 0770 /data/vendor/tombstones/rfs
    chown 0 1000 /data/vendor/tombstones/rfs/modem
    chown 0 1000 /data/vendor/tombstones/rfs/lpass
    chown 0 1000 /data/vendor/tombstones/rfs/tn
    chown 0 1000 /data/vendor/tombstones/rfs/slpi
    chown 0 1000 /data/vendor/tombstones/rfs/cdsp
    chown 0 1000 /data/vendor/tombstones/rfs/wpss
    chmod 0770 /data/vendor/tombstones/rfs/modem
    chmod 0770 /data/vendor/tombstones/rfs/lpass
    chmod 0770 /data/vendor/tombstones/rfs/tn
    chmod 0770 /data/vendor/tombstones/rfs/slpi
    chmod 0770 /data/vendor/tombstones/rfs/cdsp
    chmod 0770 /data/vendor/tombstones/rfs/wpss

    mkdir -p /data/vendor/wifi/sockets
    mkdir -p /data/vendor/wifi/wpa/sockets
    chown 0 0 /data/vendor/wifi
    chmod 0771 /data/vendor/wifi
    chown 1000 1000 /data/vendor/wifi/sockets
    chmod 0771 /data/vendor/wifi/sockets
    chown 1000 1000 /data/vendor/wifi/wpa
    chmod 0770 /data/vendor/wifi/wpa
    chown 1000 1000 /data/vendor/wifi/wpa/sockets
    chmod 0770 /data/vendor/wifi/wpa/sockets

    grep ' /data/vendor ' /proc/mounts
    ls -ldZ /data/vendor /data/vendor/wifi /data/vendor/wifi/sockets
} >>$LOG 2>&1
