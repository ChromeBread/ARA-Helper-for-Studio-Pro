"""Write the test signals used to check Studio Pro / Melodyne overlap behaviour (48 kHz, mono, 16-bit).

step_tone.wav     8 s of 0.5 s notes at a constant -14 dBFS RMS: any level change in a mixdown is a bug.
sustain_tone.wav  3 s of one A3 note: a long "word ending" to trim and extend.
quiet_1k.wav      4 s of 1 kHz at -43 dBFS RMS: a *different* source to lay over another event.

Usage: python make_test_tones.py [output folder]
"""
import math
import os
import struct
import sys
import wave

SR = 48000


def write(path, freqs, seconds_each, amp):
    phase, frames = 0.0, []
    for f in freqs:
        for _ in range(int(SR * seconds_each)):
            frames.append(int(32767 * amp * math.sin(phase)))
            phase += 2 * math.pi * f / SR  # phase-continuous: no clicks at note changes
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(struct.pack("<%dh" % len(frames), *frames))
    return frames


def note(name):
    return 440.0 * 2 ** ({"A3": -12, "B3": -10, "C4": -9, "D4": -7, "E4": -5}[name] / 12)


if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else "."
    os.makedirs(out, exist_ok=True)
    steps = [note(n) for n in "A3 B3 C4 D4 E4 D4 C4 B3".split()] * 2
    f = write(os.path.join(out, "step_tone.wav"), steps, 0.5, 0.28)
    write(os.path.join(out, "sustain_tone.wav"), [note("A3")], 3.0, 0.28)
    write(os.path.join(out, "quiet_1k.wav"), [1000.0], 4.0, 0.01)
    rms = math.sqrt(sum(x * x for x in f) / len(f)) / 32768
    assert abs(20 * math.log10(rms) + 14.0) < 0.3 and len(f) == 8 * SR  # self-check: 8 s at -14 dBFS
    print("wrote step_tone.wav, sustain_tone.wav, quiet_1k.wav to", os.path.abspath(out))
