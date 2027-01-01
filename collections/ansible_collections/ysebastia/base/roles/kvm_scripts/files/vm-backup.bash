#!/bin/bash

# virsh translates its output according to the system locale (e.g. "en cours
# d'execution" instead of "running" under fr_FR) : force C so domstate
# comparisons work reliably.
export LC_ALL=C

# Usage: ./vm-backup.bash <guest> [backup_dir] [norestart]
# EXCLUDE_DISKS: logical volume names (space separated) left out of the copy,
# e.g. EXCLUDE_DISKS=vm_backup_data for the BackupPC pool, copied by rsync.
guest="${1}"
DIR="${2:-/var/lib/libvirt/backup}"
NORESTART="${3}"
SNAP_SIZE="${SNAP_SIZE:-50%ORIGIN}"
SNAP_SUFFIX="_bkpsnap"
SHUTDOWN_TIMEOUT=120
EXCLUDE_DISKS="${EXCLUDE_DISKS:-}"

if [ -z "${guest}" ] ; then
        echo "missing guest argument"
        exit 1
fi

virsh dominfo "${guest}" &> /dev/null
if [[ ${?} -eq 1 ]]; then
        echo "${guest} is not a guest"
        exit 1
fi

mkdir -p "${DIR}"  &> /dev/null

echo "$(date) : ${guest}"
virsh dumpxml "${guest}" > "/tmp/${guest}.xml"
disks=""
for l in $(grep "source dev" "/tmp/${guest}.xml" | awk '{print $2}')
do
        lv=$(echo "${l}" | awk -F '/' '{print $4}'|sed "s/'//g")
        if [[ " ${EXCLUDE_DISKS} " == *" ${lv} "* ]]; then
                echo "$(date) : ${lv} excluded (EXCLUDE_DISKS)"
                continue
        fi
        disks="${disks} ${l}"
done
if [ -z "${disks}" ]; then
        echo "$(date) : no disk left to back up for ${guest}"
        exit 1
fi

# A leftover snapshot holds old data (or belongs to a backup still running) :
# refuse it, before stopping the guest.
leftover=0
for l in ${disks}
do
        vg=$(echo "${l}" | awk -F '/' '{print $3}')
        lv=$(echo "${l}" | awk -F '/' '{print $4}'|sed "s/'//g")
        if lvs "${vg}/${lv}${SNAP_SUFFIX}" &> /dev/null; then
                echo "$(date) : snapshot ${vg}/${lv}${SNAP_SUFFIX} already exists"
                echo "if no backup is running : lvremove ${vg}/${lv}${SNAP_SUFFIX}"
                leftover=1
        fi
done
if [ "${leftover}" -eq 1 ]; then
        echo "$(date) : aborting backup of ${guest} (leftover snapshot)"
        exit 1
fi

# Snapshots created by this run, removed on exit whatever the reason.
snapshots=()
# shellcheck disable=SC2329  # called by trap
remove_snapshots() {
        local status=$? snap
        for snap in "${snapshots[@]}"
        do
                echo "$(date) : removing snapshot ${snap}"
                if ! lvremove -f "${snap}" > /dev/null; then
                        echo "$(date) : FAILED removal of ${snap}"
                        status=1
                fi
        done
        exit "${status}"
}
trap remove_snapshots EXIT

was_running=0
if [ "$(virsh domstate "${guest}")" == "running" ]; then
        was_running=1
        echo "$(date) : stopping ${guest}"
        virsh shutdown "${guest}" &> /dev/null
        waited=0
        while [ "$(virsh domstate "${guest}")" != "shut off" ]; do
                sleep 2
                waited=$((waited + 2))
                if [ "${waited}" -ge "${SHUTDOWN_TIMEOUT}" ]; then
                        echo "$(date) : force stopping ${guest} (timeout ${SHUTDOWN_TIMEOUT}s)"
                        virsh destroy "${guest}" &> /dev/null
                        break
                fi
        done
fi

snap_ok=1
rc=0
for l in ${disks}
do
        vg=$(echo "${l}" | awk -F '/' '{print $3}')
        lv=$(echo "${l}" | awk -F '/' '{print $4}'|sed "s/'//g")
        echo "$(date) : snapshot ${lv}${SNAP_SUFFIX}"
        if lvcreate -s -n "${lv}${SNAP_SUFFIX}" -l "${SNAP_SIZE}" "/dev/${vg}/${lv}" > /dev/null; then
                snapshots+=("${vg}/${lv}${SNAP_SUFFIX}")
        else
                echo "$(date) : FAILED snapshot ${lv}${SNAP_SUFFIX}"
                snap_ok=0
        fi
done

if [ "${was_running}" -eq 1 ]; then
        if [ "${NORESTART}" == "norestart" ]; then
                echo "$(date) : ${guest} left stopped (norestart option)"
        else
                echo "$(date) : restarting ${guest}"
                virsh start "${guest}" &> /dev/null
        fi
fi

if [ "${snap_ok}" -eq 0 ]; then
        echo "$(date) : aborting backup of ${guest} (snapshot failure)"
        exit 1
fi

for l in ${disks}
do
        vg=$(echo "${l}" | awk -F '/' '{print $3}')
        lv=$(echo "${l}" | awk -F '/' '{print $4}'|sed "s/'//g")
        snap="/dev/${vg}/${lv}${SNAP_SUFFIX}"
        used=$(lvs --noheading -o snap_percent "${snap}" 2>/dev/null | tr -d ' ')
        echo "$(date) : LVM -> ${lv}.raw"
        if ! /usr/bin/qemu-img convert -f raw "${snap}" -O raw "${DIR}/${lv}.raw"; then
                echo "$(date) : FAILED copy of ${lv} (${DIR}/${lv}.raw is not valid)"
                rc=1
        fi
        if [ -n "${used}" ]; then
                echo "$(date) : snapshot ${lv}${SNAP_SUFFIX} filled at ${used}% (before removal)"
        fi
        echo ""
done
cp -f "/tmp/${guest}.xml" "${DIR}/${guest}.xml"
exit "${rc}"
