"""Dominant frequency per 100 ms block of a 16-bit WAV (FFT peak with parabolic interpolation).

Usage: python pitch.py <unedited source.wav> <mixdown.wav>...  -> semitones vs the source per block. Needs numpy.
"""
import sys, wave
import numpy as np

def pitches(path, block_s=0.1):
    with wave.open(path) as w:
        ch, sr, n = w.getnchannels(), w.getframerate(), w.getnframes()
        x = np.frombuffer(w.readframes(n), np.int16).astype(np.float64).reshape(-1, ch).mean(axis=1)
    step = int(sr * block_s)
    out = []
    for i in range(0, len(x) - step + 1, step):
        seg = x[i:i + step] * np.hanning(step)
        spec = np.abs(np.fft.rfft(seg, 8 * step))
        k = int(np.argmax(spec[1:])) + 1
        a, b, c = np.log(spec[k - 1:k + 2] + 1e-9)
        k += 0.5 * (a - c) / (a - 2 * b + c)
        out.append((i / sr, k * sr / (8 * step)))
    return out

if __name__ == "__main__":
    ref = dict(pitches(sys.argv[1]))  # unedited source
    for path in sys.argv[2:]:
        print("==", path.split("\\")[-1])
        row = []
        for t, f in pitches(path):
            semis = 12 * np.log2(f / ref[t]) if t in ref else float("nan")
            row.append(f"{t:.1f}:{semis:+.1f}")
        print("  " + " ".join(row))
