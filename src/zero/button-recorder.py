#!/usr/bin/env python3
"""Codec Zero: press once for a fixed-duration, mono WAV recording."""

import argparse
from datetime import datetime
from pathlib import Path
import socket
import subprocess
from time import sleep
from uuid import uuid4
import wave

RATE = 44100
CHANNELS = 1
WIDTH = 2  # signed 16-bit little-endian PCM
DEVICE = "plughw:CARD=Zero,DEV=0"


def read_frames(stream, frames):
    """Read exactly the requested number of mono PCM frames."""
    size = frames * CHANNELS * WIDTH
    data = stream.read(size)
    if len(data) != size:
        raise RuntimeError(f"Capture ended early: expected {size} bytes, got {len(data)}")
    return data


def init_wav(wav):
    wav.setnchannels(CHANNELS)
    wav.setsampwidth(WIDTH)
    wav.setframerate(RATE)


def record(directory, seconds, preroll, red):
    # A random suffix prevents overwrites even if an offline Pi's clock is wrong.
    stamp = datetime.now().strftime("%Y%m%d-%H%M%S")
    base = f"{socket.gethostname()}-{stamp}-{uuid4().hex[:6]}"
    raw = directory / "raw" / f"{base}-raw.wav"
    clean = directory / f"{base}.wav"
    raw_part = raw.with_suffix(".wav.part")
    clean_part = clean.with_suffix(".wav.part")
    command = [
        "arecord", "-q", "-D", DEVICE, "-f", "S16_LE",
        "-r", str(RATE), "-c", str(CHANNELS),
        "-t", "raw", "-d", str(seconds + preroll),
    ]
    process = None
    try:
        red.blink(on_time=0.15, off_time=0.15)
        print(f"Pre-roll: {preroll} s", flush=True)
        # One uninterrupted stream; count actual samples rather than sleeping.
        process = subprocess.Popen(command, stdout=subprocess.PIPE)
        with wave.open(str(raw_part), "wb") as full, wave.open(str(clean_part), "wb") as usable:
            init_wav(full)
            init_wav(usable)
            if preroll:
                full.writeframesraw(read_frames(process.stdout, RATE * preroll))
            red.on()  # GPIO Zero stops blinking and leaves the LED lit.
            print(f"Recording: {seconds} s", flush=True)

            frames_left = RATE * seconds
            while frames_left:
                count = min(frames_left, 4096)
                block = read_frames(process.stdout, count)
                full.writeframesraw(block)
                usable.writeframesraw(block)
                frames_left -= count

        if process.wait(timeout=5):
            raise RuntimeError("arecord exited unsuccessfully")
        raw_part.rename(raw)
        clean_part.rename(clean)
        return raw, clean

    finally:
        if process is not None:
            if process.poll() is None:
                process.terminate()
                try:
                    process.wait(timeout=3)
                except subprocess.TimeoutExpired:
                    process.kill()
                    process.wait()
            process.stdout.close()
        # Never leave an incomplete recording with a normal .wav extension.
        raw_part.unlink(missing_ok=True)
        clean_part.unlink(missing_ok=True)
        red.off()


def main():
    from gpiozero import Button, LED

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--seconds", type=int, default=10,
                        help="Usable recording duration (default: 10)")
    parser.add_argument("--pre-roll", type=int, default=1,
                        help="Startup samples to exclude, in seconds (default: 1)")
    parser.add_argument("--directory", type=Path, default=Path.home() / "recordings")
    args = parser.parse_args()
    if args.seconds < 1 or args.pre_roll < 0:
        parser.error("seconds must be positive and pre-roll nonnegative")
    directory = args.directory.expanduser()
    directory.mkdir(parents=True, exist_ok=True)
    (directory / "raw").mkdir(exist_ok=True)

    with Button(27, pull_up=True, bounce_time=0.05) as button, \
         LED(23) as green, LED(24) as red:
        try:
            while True:
                red.off()
                green.on()
                print("Ready. Press the Codec Zero button (Ctrl+C to exit).", flush=True)
                # A press during capture is ignored; require a fresh press.
                button.wait_for_release()
                button.wait_for_press()
                green.off()
                try:
                    raw, clean = record(directory, args.seconds, args.pre_roll, red)
                    print(f"Saved: {clean}\nOriginal: {raw}", flush=True)
                except (OSError, RuntimeError, subprocess.SubprocessError) as exc:
                    print(f"Recording failed: {exc}", flush=True)
                    red.blink(on_time=0.07, off_time=0.07)
                    sleep(2)
        except KeyboardInterrupt:
            print("\nStopped.", flush=True)
        finally:
            red.off()
            green.off()


if __name__ == "__main__":
    main()
