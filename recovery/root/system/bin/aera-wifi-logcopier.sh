#!/system/bin/sh
while ! test -d /data/media/0; do
    sleep 2
done
mkdir -p /data/media/0/AERA/logs 2>/dev/null
while true; do
    for f in /tmp/recovery/*.log /tmp/recovery/*.txt /tmp/recovery/*.rc; do
        [ -f "$f" ] && cp -f "$f" /data/media/0/AERA/logs/ 2>/dev/null
    done
    sleep 3
done
