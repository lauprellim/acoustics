#!/usr/bin/env python3
"""Analyze CSV files produced by the acoustics Chrony monitor.

Requires Python 3 and matplotlib. Run on the analysis workstation, not
necessarily on the collector. Statistics describe monitoring observations,
not independent NTP samples. Times are relative to the selected NTP source.
"""
import argparse
import csv
import math
import statistics as st
from pathlib import Path

import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt

METRICS = {
    'system_time_s': (1e6, 'System time correction', 'µs'),
    'last_offset_s': (1e6, 'Last offset', 'µs'),
    'rms_offset_s': (1e6, 'RMS offset', 'µs'),
    'frequency_ppm': (1, 'Frequency', 'ppm'),
    'residual_frequency_ppm': (1, 'Residual frequency', 'ppm'),
    'skew_ppm': (1, 'Skew', 'ppm'),
    'root_delay_s': (1e3, 'Root delay', 'ms'),
    'root_dispersion_s': (1e6, 'Root dispersion', 'µs'),
    'error_bound_s': (1e3, 'Estimated error bound', 'ms'),
    'update_interval_s': (1, 'Update interval', 's'),
}


def percentile(values, p):
    """Linear interpolation, equivalent to the usual inclusive percentile."""
    values = sorted(values)
    index = (len(values) - 1) * p
    lo, hi = math.floor(index), math.ceil(index)
    return values[lo] + (values[hi] - values[lo]) * (index - lo)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input', type=Path)
    parser.add_argument('--output-dir', type=Path, default=Path('figures'))
    args = parser.parse_args()
    out = args.output_dir
    out.mkdir(parents=True, exist_ok=True)
    with args.input.open(newline='') as f:
        reader = csv.DictReader(f)
        required = set(METRICS) | {'elapsed_s', 'reference_time', 'leap_status', 'error', 'hostname', 'reference_address'}
        if not required.issubset(reader.fieldnames or []):
            parser.error('CSV is missing one or more monitor fields')
        raw = list(reader)
    if not raw:
        parser.error('CSV is empty')
    if len({r['hostname'] for r in raw}) != 1:
        parser.error('Analyze one collector at a time')
    times, rows, values = [], [], {k: [] for k in METRICS}
    invalid = 0
    for r in raw:
        try:
            t = float(r['elapsed_s']) / 60
            if not math.isfinite(t):
                raise ValueError('nonfinite elapsed time')
        except (TypeError, ValueError):
            invalid += 1
            continue
        times.append(t)
        rows.append(r)
        try:
            if r['error'] or r['leap_status'] != 'Normal':
                raise ValueError('not synchronized or query failed')
            nums = {k: float(r[k]) * scale for k, (scale, _, _) in METRICS.items()}
            if not all(math.isfinite(v) for v in nums.values()):
                raise ValueError('nonfinite metric')
        except (TypeError, ValueError):
            invalid += 1
            nums = dict.fromkeys(METRICS, math.nan)
        for k, v in nums.items():
            values[k].append(v)
    if not times or not any(math.isfinite(v) for v in values['error_bound_s']):
        parser.error('No usable synchronized observations')
    if any(b < a for a, b in zip(times, times[1:])):
        parser.error('Elapsed time is not monotonic')
    updates = []
    previous = None
    for i, r in enumerate(rows):
        if not math.isfinite(values['error_bound_s'][i]):
            continue
        ref = (r['reference_address'], r['reference_time'])
        if ref != previous:
            updates.append(i)
            previous = ref
    with (out / 'summary.csv').open('w', newline='') as f:
        w = csv.writer(f)
        w.writerow(['metric','unit','n','mean','median','sample_std','min','max','p95','abs_p95','initial','final'])
        for k, (_, label, unit) in METRICS.items():
            a = [v for v in values[k] if math.isfinite(v)]
            w.writerow([label,unit,len(a),st.mean(a),st.median(a),st.stdev(a) if len(a)>1 else '',min(a),max(a),percentile(a,.95),percentile([abs(v) for v in a],.95),a[0],a[-1]])
    with (out / 'reference_updates.csv').open('w', newline='') as f:
        w = csv.DictWriter(f, fieldnames=raw[0].keys())
        w.writeheader()
        w.writerows(rows[i] for i in updates)
    host = raw[0]['hostname']
    def plot(name, title, ylabel, series, zero=False, markers=False):
        fig, ax = plt.subplots(figsize=(9, 4.2), layout='constrained')
        for key, label, step in series:
            if step:
                ax.step(times, values[key], where='post', label=label, linewidth=1.5)
            else:
                ax.plot(times, values[key], label=label, linewidth=1.5)
        if markers:
            for i in updates[1:]:
                ax.axvline(times[i], color='0.65', alpha=.45, linewidth=.8, linestyle=':')
        if zero:
            ax.axhline(0, color='0.45', linewidth=.8)
        ax.set(title=f'{host} — {title}', xlabel='Elapsed time (minutes)', ylabel=ylabel)
        ax.grid(alpha=.25)
        if len(series)>1:
            ax.legend()
        fig.savefig(out / (name+'.png'), dpi=160)
        plt.close(fig)
    plot('01-offset','Clock offsets','Offset (µs)', [('last_offset_s','Last offset',True),('system_time_s','Remaining system correction',False)], True, True)
    plot('02-rms-offset','RMS offset','RMS offset (µs)', [('rms_offset_s','RMS offset',True)], markers=True)
    plot('03-frequency','Frequency correction','Frequency (ppm)', [('frequency_ppm','Frequency',True)], markers=True)
    plot('04-skew','Frequency uncertainty','Skew (ppm)', [('skew_ppm','Skew',True)], markers=True)
    plot('05-root-dispersion','Root dispersion','Dispersion (µs)', [('root_dispersion_s','Root dispersion',False)], markers=True)
    plot('06-error-bound','Estimated clock-error bound','Error bound (ms)', [('error_bound_s','Error bound',False),('root_delay_s','Root delay (not halved)',True)], markers=True)
    print(f'Collector: {host}')
    print(f'Rows: {len(raw)}; invalid/unsynchronized: {invalid}')
    print(f'Observed reference states: {len(updates)} (including initial)')
    print(f'Output: {out}')


if __name__ == '__main__':
    main()
