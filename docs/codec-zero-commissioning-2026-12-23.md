# Codec Zero commissioning — December 23, 2026

## Hardware and software

- Coordinator: acoustics-gen, Raspberry Pi 3 with DAC+, 192.168.1.100.
- First functional collector: acoustics-01, Raspberry Pi Zero 2 W with Codec Zero, 192.168.1.102.
- acoustics-00 (192.168.1.101): intermittent codec I/O and GPIO faults; after solder rework the button worked but audio stopped working. Defer inspection/repair of its GPIO header. The precise fault is not proven.
- One Codec Zero available; the same HAT was tested on both collectors. Two additional Zero 2 W boards are on order; acoustics-04 (192.168.1.105) is planned as a spare.
- OS: Raspberry Pi OS Lite, Debian Trixie 13.8, arm64, observed kernel 6.18.65+rpt-rpi-v8.
- On acoustics-01, ALSA capture, mixer, button (BCM GPIO27), green LED (GPIO23), and red LED (GPIO24) all tested successfully.
- ALSA configuration saved with alsactl store and settings verified after reboot.

## Audio configuration

| Setting | Value |
|---|---|
| ALSA device | plughw:CARD=Zero,DEV=0 |
| Sample rate | 44100 Hz |
| PCM | signed 16-bit little-endian, mono |
| Mic 2 Volume | 5 (+24 dB) |
| ALC Switch | off,off |
| ADC HPF Switch | off |
| Pre-roll | 1 s (44100 samples), configurable |

Official mixer state: [Raspberry Pi Pi-Codec](https://github.com/raspberrypi/Pi-Codec), file Codec_Zero_OnboardMIC_record_and_SPK_playback.state. Reference: [Raspberry Pi Audio HATs documentation](https://www.raspberrypi.com/documentation/accessories/audio.html).

## Startup artifact investigation

Every newly opened capture stream produced a large positive transient, independent of when speech began. In clap-001.wav on acoustics-00, the first 6456 samples (146.4 ms) were exactly +32767. Enabling the ADC high-pass filter altered the transient and introduced a negative undershoot; the HPF was subsequently disabled. ALC was confirmed off. The waveform is consistent with a startup DC/bias settling transient, but the precise electrical cause is unknown.

A single 30-second capture divided into three 10-second files:

```bash
arecord -D plughw:CARD=Zero,DEV=0 \
    -f S16_LE -r 44100 -c 1 \
    -d 30 --max-file-time=10 continuous.wav
```

The startup transient occurred only in the first file, including after a cold boot and when the same HAT was transferred to acoustics-01. This implicates capture-stream startup rather than WAV file boundaries. It does not establish that every Codec Zero behaves this way.

On acoustics-01:

| File | RMS amplitude | RMS dBFS |
|---|---:|---:|
| continuous-01.wav | 0.129120 | -17.8 |
| continuous-02.wav | 0.012164 | -38.3 |
| continuous-03.wav | 0.013911 | -37.1 |

Levels are digital, not calibrated dB SPL. The later files had a small residual mean offset (about -0.0038). Adopt a 1-second pre-roll, retain original audio, and verify startup settling for future HATs.

## Standalone recorder

button-recorder.py implemented and successful recording obtained on acoustics-01. Press the GPIO27 button once; green LED indicates ready, flashing red indicates pre-roll, solid red indicates usable capture. Default duration is 10 seconds; pre-roll and duration are configurable. The script counts samples from a single uninterrupted arecord stream and saves both a clean 10-second file and an 11-second original under recordings/raw/. Names include hostname, local clock timestamp and random suffix. Run with:

```bash
python3 ~/button-recorder.py
```

## Preliminary Lab 2 echo test

Clean recording: acoustics-01-20261215-234035-251234.wav. Actual session was December 23; filename indicates the collector clock was stale. Duration 10 s, 441000 samples; no startup saturation. Three handclaps, all clipped at the direct transient:

| Clap | Time at first 0.3 threshold (s) | Full-scale samples | Candidate envelope peak A (ms) | B (ms) |
|---|---:|---:|---:|---:|
| 1 | 2.031 | 42 | 15.56 | 29.48 |
| 2 | 4.144 | 202 | 15.01 | 28.50 |
| 3 | 7.510 | 48 | 14.20 | 27.89 |

Recurring peaks near 14.92 and 28.62 ms correspond to excess propagation distances of ~5.12 and ~9.82 m at 343 m/s. Approximate co-located equivalent wall distances ~2.56 and ~4.91 m. Ceiling and wall are plausible reflectors, not confirmed assignments. Clipping and overlapping reflections prevent a precise sound-speed estimate from this crude setup.

## Next session

1. Leave acoustics-00 out of service until the header can be inspected and tested systematically.
2. Verify the remaining collectors and new Codec Zero boards, including cold-start, mixer state, GPIO and 1-second pre-roll.
3. Initialize coordinator wall-clock time/Chrony before collecting timestamped data.
4. Generate a reproducible broadband pulse or short sweep on acoustics-gen, play at moderate level through a KRK speaker, and record direct and reflected sound on acoustics-01. Measure source/mic/reflector positions and room temperature, avoid clipping, repeat at several distances.
5. Automate coordinator-triggered capture and file retrieval; compare direct and reflected arrivals in the same recording (no cross-device clock precision needed for this delay).
6. Develop the Lab 2 WAV analyzer on the existing acoustics web app: transient zoom/cursors, sample and time differences, clipping detection, and speed-of-sound calculation. Keep uploads bounded (30 s), ephemeral and behind class authentication.
7. Incorporate known-good ALSA settings and recording software into collector provisioning. Design an enclosure with mic, button and LED access.
