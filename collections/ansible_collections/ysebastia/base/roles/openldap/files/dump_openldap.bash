#!/bin/bash
# Daily dump of every LDAP base, one file per day of the month.
# slapd keeps running: slapcat reads an mdb database safely while slapd is
# active, so authentication is never cut during the dump.
# The dumps hold the password hashes: readable by root only.
set -o pipefail
umask 077

path_backup="/var/lib/save/ldap"

PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin:$PATH
export PATH

mkdir -p "${path_backup}"
chmod 700 "${path_backup}"

rc=0
count=0
while IFS= read -r base
do
        count=$((count + 1))
        file="${path_backup}/DUMP_ldap_$(date +%d)_${base}.ldif.bz2"
        if ! slapcat -b "${base}" | bzip2 -c -9 > "${file}"; then
                echo "dump_openldap: slapcat failed for ${base}" >&2
                rc=1
        fi
done < <(ldapsearch -x -s base -b "" namingContexts -LLL | awk '/^namingContexts:/ {print $NF}')

if [ "${count}" -eq 0 ]; then
        echo "dump_openldap: no LDAP base found (slapd down?)" >&2
        rc=1
fi

# A file rewritten by ">" keeps its old mode: fix the dumps made before umask 077.
find "${path_backup}" -type f ! -perm 0600 -exec chmod 600 {} +
find "${path_backup}" -type f -mtime +365 -delete

exit "${rc}"
