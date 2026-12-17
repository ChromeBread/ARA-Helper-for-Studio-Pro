"""RMS level per 20 ms of a 16-bit WAV; prints overall stats and any dips/swells vs the median."""
import sys, wave, math, struct

def rms_blocks(path, block_ms=20):
    with wave.open(path) as w:
        ch, sr, n = w.getnchannels(), w.getframerate(), w.getnframes()
        data = struct.unpack("<%dh" % (n * ch), w.readframes(n))
    mono = [sum(data[i:i + ch]) / ch for i in range(0, len(data), ch)]
    step = sr * block_ms // 1000
    out = []
    for i in range(0, len(mono) - step + 1, step):
        seg = mono[i:i + step]
        r = math.sqrt(sum(x * x for x in seg) / step) / 32768
        out.append((i / sr, 20 * math.log10(r) if r > 0 else -120.0))
    return out

for path in sys.argv[1:]:
    b = rms_blocks(path)
    levels = sorted(v for _, v in b)
    med = levels[len(levels) // 2]
    odd = [(t, v) for t, v in b if abs(v - med) > 1.5]
    print(f"== {path.split(chr(92))[-1]}: {b[-1][0] + 0.02:.2f}s  median {med:.1f} dB  min {levels[0]:.1f}  max {levels[-1]:.1f}")
    # group consecutive odd blocks into ranges
    rng = []
    for t, v in odd:
        if rng and t - rng[-1][1] <= 0.021:
            rng[-1][1] = t; rng[-1][2] = min(rng[-1][2], v); rng[-1][3] = max(rng[-1][3], v)
        else:
            rng.append([t, t, v, v])
    for a, e, lo, hi in rng[:30]:
        print(f"   {a:5.2f}-{e + 0.02:5.2f}s  {lo:6.1f} .. {hi:6.1f} dB")
    if not rng:
        print("   flat (no block deviates > 1.5 dB from median)")
