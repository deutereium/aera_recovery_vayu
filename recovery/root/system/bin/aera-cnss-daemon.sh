#!/system/bin/sh
LOG=/tmp/recovery/cnss-daemon.log
mkdir -p /tmp/recovery
exec >>$LOG 2>&1
echo "=== $(date) cnss wrapper start"
while true; do
    echo "=== $(date) starting cnss-daemon"
    /vendor/bin/cnss-daemon -n -d -l
    echo "=== $(date) cnss-daemon exited rc=$?"
    sleep 2
done
