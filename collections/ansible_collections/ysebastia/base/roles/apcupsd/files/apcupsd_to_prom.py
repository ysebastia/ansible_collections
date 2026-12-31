#!/usr/bin/env python3
"""Write the APC UPS metrics of apcaccess for the node_exporter textfile collector.

Run by apcupsd-to-prom.timer. The .prom file is replaced atomically. When
apcaccess fails, the previous file is kept and the script exits 1: the
apcupsd_exporter_timestamp_seconds metric then stops moving.
"""
import argparse
import os
import re
import subprocess
import sys
import tempfile
import time

PROM_FILE = "apcupsd.prom"
LINE_RE = re.compile(r"^(\w+)\s*:\s*(.*?)\s*$")

# (metric, help, apcaccess key)
GAUGES = (
    ("apcupsd_battery_charge_percent", "Battery charge level percent.", "BCHARGE"),
    ("apcupsd_load_percent", "UPS load percent.", "LOADPCT"),
    ("apcupsd_time_left_minutes", "Estimated runtime minutes.", "TIMELEFT"),
    ("apcupsd_battery_voltage_volts", "Battery voltage.", "BATTV"),
    ("apcupsd_line_voltage_volts", "Input line voltage.", "LINEV"),
    ("apcupsd_internal_temp_celsius", "Internal temperature Celsius.", "ITEMP"),
)


def parse(text):
    """Return the KEY: value pairs of `apcaccess status -u`."""
    data = {}
    for line in text.splitlines():
        match = LINE_RE.match(line)
        if match:
            data[match.group(1)] = match.group(2)
    return data


def escape(value):
    """Escape a label value (Prometheus text format)."""
    return value.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def render(data, now):
    """Return the .prom content for the parsed apcaccess data."""
    status = data.get("STATUS", "")
    labels = (
        f'model="{escape(data.get("MODEL", ""))}",'
        f'serial="{escape(data.get("SERIALNO", ""))}",'
        f'status="{escape(status)}"'
    )
    lines = []
    for name, help_text, key in GAUGES:
        try:
            value = float(data.get(key))
        except (TypeError, ValueError):
            continue
        lines += [
            f"# HELP {name} {help_text}",
            f"# TYPE {name} gauge",
            f"{name}{{{labels}}} {value}",
        ]
    lines += [
        "# HELP apcupsd_status_online 1 if UPS status is ONLINE.",
        "# TYPE apcupsd_status_online gauge",
        f"apcupsd_status_online{{{labels}}} {1 if status == 'ONLINE' else 0}",
        "# HELP apcupsd_exporter_timestamp_seconds Time of the last apcaccess read.",
        "# TYPE apcupsd_exporter_timestamp_seconds gauge",
        f"apcupsd_exporter_timestamp_seconds {int(now)}",
    ]
    return "\n".join(lines) + "\n"


def write_atomic(outdir, content):
    """Replace outdir/apcupsd.prom without a partial read by node_exporter."""
    with tempfile.NamedTemporaryFile(
        mode="w", dir=outdir, delete=False, suffix=".tmp", encoding="utf-8"
    ) as tmp:
        tmp.write(content)
    os.chmod(tmp.name, 0o644)
    os.replace(tmp.name, os.path.join(outdir, PROM_FILE))


def main():
    """Read apcaccess and write the metrics."""
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--outdir", required=True, help="textfile collector directory")
    args = parser.parse_args()
    try:
        output = subprocess.run(
            ["apcaccess", "status", "-u"],
            capture_output=True, text=True, check=True, timeout=20,
        ).stdout
    except (OSError, subprocess.SubprocessError) as error:
        print(f"apcaccess: {error}", file=sys.stderr)
        return 1
    data = parse(output)
    if "STATUS" not in data:
        print("apcaccess: no STATUS in the output", file=sys.stderr)
        return 1
    write_atomic(args.outdir, render(data, time.time()))
    return 0


if __name__ == "__main__":
    sys.exit(main())
