#!/usr/bin/python3
"""Export the last BackupPC backup of each host for the node_exporter textfile collector.

Reads the hosts file and pc/<host>/backups (tab-separated, fields of
BackupPC::Storage BackupFields), so it needs neither the BackupPC server nor
its Perl modules. Run as root: pc/ is readable by backuppc only.
"""
import argparse
import os
import re
import sys
import tempfile
import time

# BackupPC::Storage BackupFields: num type startTime endTime nFiles size ...
# ... xferErrs is the 11th field.
FIELD_TYPE, FIELD_END, FIELD_XFER_ERRS = 1, 3, 10
COMPLETE_TYPES = ("full", "incr")


def read_hosts(path):
    """Host names of the hosts file (first column, header and comments skipped)."""
    hosts = []
    with open(path, encoding="utf-8") as hosts_file:
        for line in hosts_file:
            fields = line.split("#", 1)[0].split()
            if fields and fields[0] != "host":
                hosts.append(fields[0])
    return hosts


def backups_disabled(confdir, host):
    """Value of $Conf{BackupsDisable} in the per-host config (the last assignment wins)."""
    path = os.path.join(confdir, f"{host}.pl")
    if not os.path.exists(path):
        return 0
    with open(path, encoding="utf-8") as conf:
        values = re.findall(r"\$Conf\{BackupsDisable\}\s*=\s*['\"]?(\d)", conf.read())
    return int(values[-1]) if values else 0


def last_backup(topdir, host):
    """(count, end time, transfer errors) of the complete backups of a host."""
    path = os.path.join(topdir, "pc", host, "backups")
    count, last_end, last_errors = 0, 0, 0
    if not os.path.exists(path):
        return count, last_end, last_errors
    with open(path, encoding="utf-8", errors="replace") as backups:
        for line in backups:
            fields = line.rstrip("\n").split("\t")
            if len(fields) <= FIELD_XFER_ERRS or fields[FIELD_TYPE] not in COMPLETE_TYPES:
                continue
            count += 1
            end = int(fields[FIELD_END] or 0)
            if end >= last_end:
                last_end, last_errors = end, int(fields[FIELD_XFER_ERRS] or 0)
    return count, last_end, last_errors


def render(topdir, confdir):
    lines = [
        "# HELP backuppc_last_backup_timestamp_seconds End of the last complete (full or incr) backup, 0 if none.",
        "# TYPE backuppc_last_backup_timestamp_seconds gauge",
    ]
    counts, errors, disabled = [], [], []
    for host in read_hosts(os.path.join(confdir, "hosts")):
        count, last_end, last_errors = last_backup(topdir, host)
        label = '{host="%s"}' % host.replace("\\", "\\\\").replace('"', '\\"')
        lines.append(f"backuppc_last_backup_timestamp_seconds{label} {last_end}")
        counts.append(f"backuppc_backups{label} {count}")
        errors.append(f"backuppc_last_backup_xfer_errors{label} {last_errors}")
        disabled.append(f"backuppc_backups_disabled{label} {backups_disabled(confdir, host)}")
    lines += ["# HELP backuppc_backups Complete backups kept.", "# TYPE backuppc_backups gauge"] + counts
    lines += [
        "# HELP backuppc_last_backup_xfer_errors Transfer errors of the last complete backup.",
        "# TYPE backuppc_last_backup_xfer_errors gauge",
    ] + errors
    lines += [
        "# HELP backuppc_backups_disabled $Conf{BackupsDisable} of the host (0 = scheduled).",
        "# TYPE backuppc_backups_disabled gauge",
    ] + disabled
    lines += [
        "# HELP backuppc_exporter_timestamp_seconds Time this file was written.",
        "# TYPE backuppc_exporter_timestamp_seconds gauge",
        f"backuppc_exporter_timestamp_seconds {int(time.time())}",
    ]
    return "\n".join(lines) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--topdir", default="/var/lib/backuppc")
    parser.add_argument("--confdir", default="/etc/backuppc")
    parser.add_argument("--output", required=True, help="the .prom file to write")
    args = parser.parse_args()

    content = render(args.topdir, args.confdir)
    # Written next to the target then renamed: node_exporter never reads half a file.
    directory = os.path.dirname(os.path.abspath(args.output))
    fd, tmp = tempfile.mkstemp(dir=directory, prefix=".backuppc.prom.")
    try:
        with os.fdopen(fd, "w", encoding="utf-8") as out:
            out.write(content)
        os.chmod(tmp, 0o644)
        os.replace(tmp, args.output)
    except BaseException:
        os.unlink(tmp)
        raise
    return 0


if __name__ == "__main__":
    sys.exit(main())
