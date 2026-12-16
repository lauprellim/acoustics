# PHYS 170 Acoustics — Experiment 001

## Baseline Linux clock synchronization

**Date:** December 16, 2026  
**Experiment ID:** clock-baseline-001  
**Purpose:** Establish a baseline for the stability and estimated uncertainty of Linux system-clock synchronization between the coordinator and a single wireless collector.

## 1. Experimental configuration

| Parameter | Configuration |
|---|---|
| Coordinator | Raspberry Pi 3, `acoustics-gen`, 192.168.1.100 |
| Collector | Raspberry Pi Zero 2 W, `acoustics-00`, 192.168.1.101 |
| Operating system | Debian 13.8 (Trixie), arm64 |
| Time synchronization | Chrony 4.6.1; coordinator local stratum 10; collector stratum 11 |
| Network | Private 2.4 GHz Wi-Fi (`miller-office-2.4g`) |
| Monitoring | `chronyc -n -c tracking`, queried locally by `monitor.py` |
| Duration | 1,800 s (30 min) |
| Sampling interval | 5 s |
| Network load | Ordinary operation; no controlled load introduced |
| Audio hardware | No audio-clock synchronization tested |

The coordinator was serving its local clock, rather than an external UTC reference, during the experiment. Both machines' dates had been corrected earlier in the session. Chrony actively disciplines the collector's Linux clock; the Python monitor passively records its estimates. No independent timing reference was used.

## 2. Data integrity

- The log reports 360 observations and normal completion.
- All 360 expected CSV observations are present, with no recorded query errors.
- All rows report leap status `Normal`, reference `192.168.1.100`, and stratum 11.
- First observation: 2026-12-16 15:53:39.621 UTC (10:53:39.621 EST).
- Last observation: 2026-12-16 16:23:34.621 UTC (11:23:34.621 EST).
- Samples cover approximately 0–1,795 s; the final sample occurs five seconds before the planned 1,800 s endpoint, as designed.
- Maximum deviation from the nominal five-second monotonic sampling grid: 0.631 ms, including startup. This describes the monitor's scheduling, not clock synchronization accuracy.
- All recorded error bounds agree with the formula below within 0.5 ns (rounding).
- Eleven distinct reference timestamps were observed: the initial state plus ten changes. These are observed clock-model updates, not a count of NTP packets.

## 3. Descriptive statistics

The following statistics are calculated across all 360 monitoring rows. Standard deviation is the sample standard deviation; P95 uses linear interpolation. Signed-offset statistics retain their signs. Successive rows are correlated, and repeated values often represent the same reference update. These are descriptive statistics of the monitored state over time, not 360 independent NTP measurements or a statistical confidence interval.

| Metric | Unit | Mean | Median | SD | Minimum | Maximum | P95 |
|---|---|---:|---:|---:|---:|---:|---:|
| Remaining system correction | µs | -6.752 | -0.784 | 12.526 | -54.469 | 6.935 | 6.627 |
| Last offset | µs | 16.276 | 16.152 | 17.845 | -6.940 | 41.464 | 41.464 |
| RMS offset | µs | 557.882 | 584.735 | 87.641 | 404.590 | 684.685 | 684.685 |
| Frequency | ppm | 20.087 | 20.086 | 0.013 | 20.065 | 20.111 | 20.111 |
| Residual frequency | ppm | 0.0018 | 0.0010 | 0.0017 | 0.0000 | 0.0040 | 0.0040 |
| Skew | ppm | 0.0667 | 0.0690 | 0.0141 | 0.0460 | 0.0870 | 0.0870 |
| Root delay | ms | 3.196147 | 3.196147 | 0 | 3.196147 | 3.196147 | 3.196147 |
| Root dispersion | µs | 365.636 | 342.191 | 103.918 | 213.588 | 659.079 | 568.313 |
| Estimated error bound | ms | 1.974 | 1.948 | 0.101 | 1.817 | 2.263 | 2.172 |
| Reported update interval | s | 175.61 | 210.50 | 101.02 | 48.30 | 388.10 | 388.10 |

The 95th percentile of the absolute remaining system correction was 28.989 µs; that of the absolute last offset was 41.464 µs. The reported RMS offset is Chrony's own running statistic, which can include history preceding this experiment; it is not the RMS of the 360 recorded last-offset values.

Full numerical results: [summary.csv](figures/summary.csv). Reference-state transitions: [reference_updates.csv](figures/reference_updates.csv).

## 4. Graphs and interpretation

The vertical dotted lines indicate when a changed reference timestamp was first observed by the monitor (five-second resolution).

### 4.1 Clock offset

![Clock offsets](figures/01-offset.png)

The last offset ranges from -6.940 to +41.464 µs. The remaining system correction stays between -54.469 and +6.935 µs. These two fields have distinct meanings: the last offset is the estimated offset on the last clock update, whereas system time is the remaining correction relative to Chrony's internal NTP clock. Neither independently establishes the actual physical clock difference.

### 4.2 RMS offset

![RMS offset](figures/02-rms-offset.png)

Chrony's running RMS offset falls from 684.685 to 404.590 µs, a reduction of 40.9%. This reflects the evolution of Chrony's internal history, not a direct measurement of true timing error.

### 4.3 Frequency correction

![Frequency correction](figures/03-frequency.png)

The frequency estimate rises only from 20.065 to 20.111 ppm. The narrow range (0.046 ppm) suggests a stable frequency model during this run. An uncompensated frequency error of about 20 ppm would accumulate roughly 72 ms per hour. This is a Linux clock estimate relative to the coordinator, not the audio codec sampling-clock error.

### 4.4 Frequency uncertainty

![Frequency uncertainty](figures/04-skew.png)

Skew declines from 0.087 to 0.046 ppm (47.1%), with a few small upward revisions. Chrony is refining its estimate of the collector's frequency error.

### 4.5 Root dispersion

![Root dispersion](figures/05-root-dispersion.png)

Root dispersion grows between reference updates and falls when the model is refreshed. This sawtooth behavior is expected. Values range from 213.588 to 659.079 µs. The recorded root delay remains constant at 3.196147 ms; this is the reported tracking metric, not evidence that every packet's round-trip delay was identical.

### 4.6 Estimated clock-error bound

![Estimated error bound](figures/06-error-bound.png)

Chrony's documented expression for an estimated error bound is:

```
error_bound = abs(system_time) + root_dispersion + root_delay / 2
```

All quantities are in seconds before conversion. Here the bound averages 1.974 ms, with P95 2.172 ms and maximum 2.263 ms. Half the reported root delay contributes 1.598 ms to every observation, approximately 81% of the mean bound. The figure also shows the full root delay for context; only half of it enters the formula.

Because the coordinator is using its local reference, the bound concerns estimated agreement with that reference, not absolute UTC accuracy. The observed maximum is not a guarantee for future experiments. Network asymmetry, hardware/software timestamping delays, and other model assumptions limit interpretation.

## 5. Implications for acoustics

At an assumed sound speed of 343 m/s, a 1.974 ms timing interval corresponds to 0.677 m of propagation, and 2.263 ms corresponds to 0.776 m. These are equivalent travel distances, not measured position errors. The experiment supports the feasibility of network-based coordination for sound pressure, spectra, room modes, and reverberation measurements, where sample-level alignment across devices is generally not required.

For time-of-arrival measurements and source localization, we must additionally account for recording startup offsets, independent audio sampling rates, and acoustic propagation. A calibration signal from a known position (or equidistant from the microphones), recorded before and after a continuous acquisition, can help estimate relative offset and sample-rate drift. Its physical travel time must not be mistaken for clock error. Independent validation with a known source geometry or a shared timing reference remains necessary.

## 6. Conclusions and next experiments

This baseline demonstrates stable operation of the local NTP client/server architecture throughout a single thirty-minute run. All samples were collected, the collector retained its selected reference, frequency estimates remained stable, and the estimated timing bound remained near 2 ms. These encouraging results do not yet establish true clock accuracy or audio-sample alignment.

Suggested next steps:

1. Repeat the baseline with two or more collectors simultaneously.
2. Examine convergence following a cold start and a deliberate network disconnect/reconnect.
3. Repeat under controlled network traffic, logging the traffic conditions and NTP measurement statistics.
4. Validate relative audio timing with calibration signals when the Codec Zero boards are installed.
5. Compare the measured audio timing error with the timing tolerance required for speed-of-sound and localization experiments.

## 7. Reproducing the analysis

Files:

- `data/clock-baseline-001.csv` — original observations.
- `data/clock-baseline-001.log` — original execution log.
- `scripts/analyze.py` — reusable Python analysis program (Python 3 and Matplotlib required).
- `figures/` — six PNG graphs, numerical summary and reference-update table.

From this directory, using a Python environment with Matplotlib:

```sh
python3 scripts/analyze.py data/clock-baseline-001.csv --output-dir figures
```

The analysis script has been run successfully on the supplied CSV in the analysis environment; it has not been tested on the Raspberry Pi itself. It does not modify system clocks. The original data files are preserved unchanged.

Technical reference: [Chrony 4.6 chronyc manual](https://chrony-project.org/doc/4.6/chronyc.html), especially the `tracking` report.
