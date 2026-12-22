# FIR-IIR-Filter_Analysis
# FIR/IIR Filter Analysis under Finite Word Length

## Problem
Remove 200 Hz noise from a 50 Hz signal, and study the effect of limited coefficient precision.

## Method
- MATLAB simulation, 1000 Hz sampling rate
- 50th-order FIR and 4th-order Butterworth IIR low-pass filters, 100 Hz cutoff
- FIR coefficients quantized to 4, 8, 12 and 16 bits

## Results
| Case | SNR |
|---|---|
| Before filtering | 6.0 dB |
| FIR, full precision | 55.8 dB |
| 4 bits | 15.5 dB |
| 8 bits | 35.8 dB |
| 12 bits | 65.0 dB |
| 16 bits | 55.8 dB |

The 12-bit value is higher because rounding happened to favour these test frequencies.

![Signals](signals.png)
![Bits vs SNR](bits_vs_snr.png)
![FIR response](fir_response.png)
![IIR response](iir_response.png)

## What I learned
I learned how FIR and IIR low-pass filters remove unwanted frequencies and how to measure the improvement using SNR. I also saw that storing filter coefficients with too few bits reduces performance, which matters when building filters on real hardware.
