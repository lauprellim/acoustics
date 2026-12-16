"""
Test clock synchronization
"""


#!/usr/bin/env python3

import argparse
import csv
import socket
import subprocess
import time
from datetime import datetime, timezone
from pathlib import Path


FIELDS = [
    "reference_id",
    "reference_address",
    "stratum",
    "reference_time",
    "system_time_s",
    "last_offset_s",
    "rms_offset_s",
    "frequency_ppm",
    "residual_frequency_ppm",
    "skew_ppm",
    "root_delay_s",
    "root_dispersion_s",
    "update_interval_s",
    "leap_status",
]


def get_tracking():
    result = subprocess.run(
        ["chronyc", "-n", "-c", "tracking"],
        capture_output=True,
        text=True,
        check=True,
        timeout=3,
    )

    values = next(csv.reader([result.stdout.strip()]))

    if len(values) != len(FIELDS):
        raise ValueError("Unexpected Chrony output")

    return dict(zip(FIELDS, values))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--interval", type=float, default=5)
    parser.add_argument("--duration", type=float, default=1800)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()

    if args.interval <= 0 or args.duration <= 0:
        parser.error("Interval and duration must be positive")

    hostname = socket.gethostname()
    output = Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)

    columns = [
        "elapsed_s",
        "timestamp_utc",
        "hostname",
    ] + FIELDS + [
        "error_bound_s",
        "error",
    ]

    print(f"Collector: {hostname}")
    print(f"Duration:  {args.duration} seconds")
    print(f"Interval:  {args.interval} seconds")
    print(f"Output:    {output}")

    start = time.monotonic()
    next_sample = start
    count = 0

    with output.open("x", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=columns)
        writer.writeheader()

        try:
            while time.monotonic() - start < args.duration:

                row = {
                    "elapsed_s": f"{time.monotonic() - start:.6f}",
                    "timestamp_utc": datetime.now(
                        timezone.utc
                    ).isoformat(),
                    "hostname": hostname,
                }

                try:
                    tracking = get_tracking()
                    row.update(tracking)

                    if tracking["leap_status"] == "Normal":
                        bound = (
                            abs(float(tracking["system_time_s"]))
                            + float(tracking["root_dispersion_s"])
                            + float(tracking["root_delay_s"]) / 2
                        )

                        row["error_bound_s"] = f"{bound:.9f}"

                except (subprocess.SubprocessError,
                        ValueError, OSError, StopIteration) as e:
                    row["error"] = str(e)

                writer.writerow(row)
                f.flush()
                count += 1

                next_sample += args.interval

                while next_sample < time.monotonic():
                    next_sample += args.interval

                wake = min(next_sample, start + args.duration)
                time.sleep(max(0, wake - time.monotonic()))

        except KeyboardInterrupt:
            print("\nExperiment interrupted.")

    print(f"Finished: {count} observations.")


if __name__ == "__main__":
    main()
