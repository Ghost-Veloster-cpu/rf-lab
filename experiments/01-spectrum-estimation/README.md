# 01 · Spectrum estimation

**Status** — Planned simulation

How much does averaging smooth a spectrum, and what detail do we lose when we shorten the segments?

## Procedure

1. Generate 65,536 samples at 8 kHz. Add a 1 kHz sine wave of amplitude 1 to zero-mean Gaussian noise with standard deviation 0.5. Record the random seed.
2. Compute a one-sided periodogram using a Hann window over the entire record.
3. Estimate the power spectral density of the same samples using Welch's method with 1,024-sample Hann windows and 50% overlap.
4. Repeat with 4,096-sample windows. Use an FFT length equal to the window length in every case.
5. Overlay the estimates in dB/Hz. Zoom in around 1 kHz to compare peak widths.

## What to record

- Report the frequency bin spacing for each estimate.
- Compare the standard deviation of the estimates in dB/Hz across the 2–3 kHz noise-only band.
- Explain which setting you would use to distinguish two nearby tones and why.

Save the script and figure here with a short note on how to reproduce them.
