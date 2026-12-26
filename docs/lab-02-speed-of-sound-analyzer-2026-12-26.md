# PHYS 170 — Lab 2 Echo Analyzer: Work Summary

**Date:** Saturday, December 26, 2026  
**Project:** PHYS 170 Acoustics, Spring 2027  
**Application:** <https://acoustics.theoryofpaul.net/>  
**Repository:** `lauprellim/acoustics-web`  
**Status:** Functional prototype deployed, tested, and synchronized with GitHub; real-world acoustic validation still needed.

## 1. Laboratory objective and teaching context

Lab 2 focuses on **wave propagation and reflection**, with the principal Thursday laboratory measurement being an estimate of the **speed of sound from an echo**. Tuesday's lecture/demonstrations can cover wave propagation, reflection, impedance, and resonance (e.g., slinky, joined ropes, Max); Thursday should concentrate on an empirical measurement rather than trying to accommodate too many separate demonstrations.

Students record a sharp transient and its reflection from a hard wall, upload the WAV to the course website, identify the direct and reflected arrivals, and use

\[
c = \frac{2d}{\Delta t},
\]

where `d` is the source/microphone distance to the reflecting wall, and `Δt` is the measured round-trip echo delay. This simple relation assumes the source and microphone are nearly co-located and that the chosen peak belongs to the wall being measured. Students save the generated graph for their short lab report submitted via Canvas.

**Planned laboratory date:** Thursday, January 21, 2027.

## 2. Echo Analyzer implemented

The new tool is available at:

<https://acoustics.theoryofpaul.net/labs/2/echo/>

The Flask application now supports:

- **WAV upload:** standard RIFF/WAVE; mono or stereo; **44,100 Hz**; up to **30 seconds** and **12 MB**. For stereo, the channel with the greater RMS energy is selected to avoid cancellation from averaging opposite-phase channels.
- **In-memory processing:** student WAV data are decoded and analyzed without the application saving the uploaded audio to persistent files.
- **Numerical analysis:** NumPy/SciPy processing, a short-time RMS envelope computed using a roughly **1 ms window (44 samples)** and **0.5 ms hop (22 samples)**, and suggested transient detection with `scipy.signal.find_peaks`.
- **Scientific plotting:** Matplotlib generates a downloadable **PNG**, showing the raw waveform above the short-time RMS envelope, with numbered candidate peaks. PNG bytes are generated in memory and embedded in the returned page.
- **Interactive measurements:** the student chooses the original and reflected peaks, can edit their timestamps in milliseconds, supplies the wall distance in meters, and sees `Δt` and `c = 2d/Δt` recalculated by JavaScript in the browser.
- **Display-window choices:** 120, 250, or 400 ms after the first detected event.
- **Scientific cautions:** candidate peaks are **not automatically verified echoes**; ringing, floor and ceiling reflections, and other acoustic paths can produce misleading peaks. RMS peak timing is not identical to exact arrival-onset timing. The graphs show **digital amplitude, not calibrated SPL**.

### Files introduced or changed

| File/path | Purpose |
|---|---|
| `acoustics/echo.py` | WAV validation/decoding, RMS envelope, peak detection, Matplotlib PNG generation |
| `acoustics/templates/echo.html` | Upload page, graph, peak selectors, and measurements |
| `acoustics/static/echo.js` | Browser-side delay and speed-of-sound calculator |
| `acoustics/static/echo.css` | Echo Analyzer styling |
| `acoustics/__init__.py` | `/labs/2/echo/` route, file upload handling, security/caching headers |
| `acoustics/catalog.py` | Registers the Lab 2 tool |
| `acoustics/templates/index.html` and `lab.html` | Site navigation to the analyzer |
| `requirements.txt` | Scientific Python dependencies |
| `tests/test_echo.py`, `tests/test_echo_web.py`, `tests/test_web.py` | Analysis/website tests and updated expectations |
| `docs/`, `examples/` | Supporting documentation and synthetic examples |

The existing Lab 1 calculators remain intact.

## 3. VPS deployment and configuration

**Application directory:** `/var/www/acoustics.theoryofpaul.net/app/`  
**Service:** `acoustics.service` (Gunicorn/Flask at `127.0.0.1:8100`)  
**Public entry point:** existing HTTPS Apache reverse proxy with Basic Authentication.

Work performed:

1. Created a pre-install backup of affected application files:
   `/home/lauprellim/acoustics-before-echo-20261226-125002.tar.gz`.
2. Installed the Echo Analyzer prototype ZIP into the existing application directory. Installed the Ubuntu `unzip` utility when needed.
3. Installed **NumPy, SciPy, and Matplotlib** into this application's Python virtual environment (not system-wide).
4. Created a dedicated Matplotlib configuration/font-cache directory for the unprivileged service account:

   ```bash
   sudo install -d -o acoustics -g acoustics -m 700 /var/cache/acoustics/matplotlib
   ```

5. Added a **systemd service override** (outside the Git repository):

   ```ini
   [Service]
   Environment=MPLCONFIGDIR=/var/cache/acoustics/matplotlib
   Environment=MPLBACKEND=Agg
   ```

   This enables reliable headless PNG rendering and avoids an unwritable default Matplotlib cache path.

6. Reloaded systemd and restarted `acoustics.service`. The Echo Analyzer was confirmed functional through the live site.

**Unchanged infrastructure:** Apache virtual-host/reverse-proxy configuration, HTTPS certificates, DNS, Basic Authentication, Gunicorn listening port and worker count, firewall, and database configuration. No new service, network port, or database was introduced.

**Storage policy:** The application intentionally retains **no uploaded student WAV files, analysis measurements, or generated graphs**. Matplotlib's font/configuration cache persists. Bundled test fixtures and normal server/logging behavior are separate from student-upload retention. Students download their own PNGs and retain the original recordings locally.

## 4. Test results

The deployed code was tested under the actual `acoustics` service account, using its Matplotlib cache configuration:

```bash
cd /var/www/acoustics.theoryofpaul.net/app
sudo -u acoustics env MPLCONFIGDIR=/var/cache/acoustics/matplotlib \
  .venv/bin/python -m unittest discover -s tests -v
```

**Result: 21 tests passed; no failures or errors.** The tests cover the original calculators and site, WAV validation/processing, RMS and echo calculations, and the new Flask upload route.

A few older test assertions were updated to match changes to the Lab 1 worksheet and Lab 2 navigation. This is a successful **software baseline**, not yet a validation of measured room acoustics or peak-picking reliability in reflective spaces.

## 5. Git synchronization completed

The VPS initially used a **read-only GitHub deploy key**. As intended, it could fetch and pull from GitHub but **could not push**.

We preserved that security arrangement. On the VPS, the Echo Analyzer changes were staged and committed locally. The repository-specific Git author identity was configured because the VPS had not previously been used to make commits. The commit was:

```text
a5e5d27 Add Lab 2 echo analyzer prototype
```

A Git bundle was created and verified:

```text
/home/lauprellim/acoustics-echo-committed.bundle
```

The bundle was transferred to the Mac (`~/Desktop/acoustics-web`), imported there, and the commit pushed to GitHub using the Mac's normal publishing credentials. We confirmed the published GitHub commit and subsequently fetched it on the VPS:

```text
From github-acoustics-web:lauprellim/acoustics-web
   d2f98c1..a5e5d27  main -> origin/main

$ git status -sb
## main...origin/main
```

**Outcome:** the VPS local branch and GitHub `origin/main` were synchronized on `a5e5d27`; the Mac was used as the publishing machine. The VPS deploy key remains read-only. Note that Python virtual-environment packages and the systemd override are deployment configuration, **not** automatically included in Git history.

## 6. Synthetic echo test made in Max/MSP

A Max patch was used to produce a controlled sound consisting of a short **440 Hz sinusoidal burst** followed by an attenuated delayed copy:

- `cycle~ 440`: sinusoidal oscillator.
- `line~`: gates the oscillator with a brief envelope.
- `tapin~ 1000` / `tapout~ 47`: delay line; the **patch screenshot** shows a **47 ms** delay.
- `*~ 0.85`: reflection amplitude set to 85% of the direct signal.
- `+~`: combines direct and delayed signals.
- `sfrecord~ 1`: records a mono WAV (using a 5-second recording command).

The uploaded recording, `snd.wav`, is a valid **5.0 s, 44.1 kHz, mono, 16-bit PCM WAV** (~431 KiB). **Important test-version distinction:** direct examination of this particular uploaded WAV gives two pulses separated by **441 samples = 10.000 ms**, with the second at ~85% amplitude; the later **Max patch screenshot and web-generated chart** instead show a **47 ms** delayed reflection (approximately 47 ms between the numbered RMS peaks). These should be treated as two settings/iterations of the test rather than assuming the pictured plot was made from the earlier uploaded WAV.

The displayed online graph successfully showed:

- separate direct and delayed transients in the **raw waveform**;
- two clear peaks in the **RMS envelope**;
- suggested peaks numbered **1** and **2**;
- an appropriate time scale for measuring their separation.

For a 47 ms synthetic delay, `d = cΔt/2` corresponds to a wall distance of about **8.06 m** if `c = 343 m/s`; with `d = 8.0 m`, the formula returns about **340.4 m/s**. This makes the Max example useful for verifying the website's arithmetic as well as its waveform analysis.

The earlier 10 ms test highlighted a small edge case: due to the RMS window, peak-to-peak time may be estimated just below 10 ms, while the auto-suggestion logic requires `>= 10 ms` for a reflected arrival. Both peaks may still appear, with manual selection available.

## 7. Reusable infrastructure established

Lab 2 provides two important patterns that can be reused **within the acoustics web application**:

1. **Browser WAV upload → in-memory NumPy/SciPy analysis → student-visible results**, without accumulating student audio files on disk.
2. **Server-side Matplotlib (Agg) → in-memory PNG → downloadable scientific graph**, with no need for a graphical desktop on the VPS.

These patterns can support later work on spectral analysis, timbre, beats, phase, and environmental recordings. The Echo Analyzer's specific peak-picking algorithm is **not** yet a general-purpose audio-analysis library; common helpers can be extracted when a second analysis tool is developed. Other applications on the VPS would need their own virtual-environment dependencies and service settings.

## 8. Refinements and next steps

**Before students use the tool:**

- Validate against **real recordings** near a large reflecting wall or in a corridor, at measured distances; repeat trials and check for competing reflections.
- Compare the computed speed of sound with the expected value for room temperature; consider uncertainty from wall distance, timing, source/microphone separation, and onset/peak choice.
- Revisit the **10 ms auto-selection threshold** exposed by the synthetic test. Decide whether to lower the threshold or retain it with clearer guidance.
- Confirm that students can reliably identify the intended echo in noisy or reverberant recordings and save a PNG for their report.

**Possible later refinements (not yet implemented):**

- Additional zoom/display choices for difficult recordings.
- Better distinction between **signal onset**, **waveform maximum**, and **RMS-envelope maximum**.
- A small library of known-delay synthetic test WAVs (e.g., 10 ms, 47 ms, multiple echoes) with expected results.
- Reusable WAV-reading and Matplotlib helper functions when the next audio-analysis feature is built.
- Document systemd and dependency installation as part of the deployment/rebuild instructions.

## 9. State at the end of today's work

- **Deployed:** yes.
- **Student-facing upload, analysis, and graph interface:** functioning.
- **Automated tests:** 21 passing.
- **GitHub:** synchronized at commit `a5e5d27`.
- **Read-only VPS GitHub key:** retained.
- **Student audio/graph retention:** none by the application.
- **Synthetic Max echo demonstration:** successful (including visible 47 ms delayed pulse test).
- **Physical echo measurement validation:** still pending.

**Bottom line:** Lab 2 now has a functioning, reusable scientific audio-analysis foundation. The remaining work should focus on **physical validation and a few targeted usability refinements**, not on rebuilding the underlying server architecture.
