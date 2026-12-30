# Coherent BFSK Simulator in MATLAB

A digital communication simulation of coherent orthogonal binary frequency shift keying (BFSK) over an additive white Gaussian noise (AWGN) channel. Implements modulation and correlation-based detection from first principles, without the Communications Toolbox.

## Signal chain

```mermaid
flowchart LR
    A[Random bits] --> B[BFSK modulator]
    B --> C[AWGN channel]
    C --> D[Two correlators]
    D --> E[Decision rule]
    E --> F[Recovered bits]
    F --> G[BER measurement]
    A --> G
```

## Parameters

| Parameter | Value |
|---|---:|
| Bit rate | 1,000 bit/s |
| Sampling frequency | 32 kHz |
| Bit duration | 1 ms |
| Samples per bit | 32 |
| Frequency for bit 0 | 2 kHz |
| Frequency for bit 1 | 4 kHz |
| Number of bits | 100,000 |
| Eb/N0 sweep | 0–10 dB, in 2 dB steps |

## How it works

### 1. Modulation

For each bit interval the transmitter sends a sinusoid at either 2 kHz (bit 0) or 4 kHz (bit 1). Both complete an integer number of cycles within one bit interval, so the sampled reference vectors have equal energy and are orthogonal.

Let s0 and s1 denote the sampled reference signals. For the default parameters:

- s0 · s1 = 0 (up to floating-point precision)
- Eb = ||s0||² = ||s1||² = 16 in discrete-time sample-energy units

### 2. Channel

The received vector is r = s + w, where w consists of independent zero-mean Gaussian samples with variance N0/2. For a specified Eb/N0 in dB:

```
gamma = 10^(EbN0dB/10)
N0 = Eb/gamma
noise_std = sqrt(N0/2)
```

The energy and noise variance use consistent discrete-time units; this is a real sampled signal model, not a calibrated physical RF power calculation.

### 3. Coherent receiver

The receiver assumes known carrier phase, carrier frequencies and symbol boundaries. It compares the two correlations:

```
z0 = sum(r .* s0)
z1 = sum(r .* s1)
```

If z1 > z0, decide bit 1; otherwise decide bit 0. For equal-energy signals and equally likely bits in AWGN, this is a maximum-likelihood detector.

### 4. BER

BER is the fraction of decoded bits that differ from the transmitted bits. Coherent orthogonal BFSK has theoretical BER

```
Pb = Q(sqrt(Eb/N0)) = 0.5 * erfc(sqrt((Eb/N0)/2))
```

The simulation sweeps Eb/N0 and compares the empirical error rate with this analytical expression.

## How to run

1. Open `bfsk_simulator.m` in MATLAB.
2. Run the script. No additional toolboxes are required.
3. Check the noiseless test, BER values and two generated figures.

A fixed random seed makes the MATLAB experiment repeatable.

## Independent numerical verification

The equations and detector were cross-checked using an independent NumPy simulation with the same parameters, not by executing MATLAB. The reference figure and CSV in `results/` show that independent run; MATLAB will generate its own Monte Carlo results.

![Independent BER verification](results/ber_reference.png)

The noiseless detector must recover every bit. With noise, empirical BER should fluctuate around the theoretical curve due to finite sample counts.

## Limitations

- Ideal phase and timing synchronization; no carrier offset or phase error.
- AWGN only; no fading, multipath, or interference.
- Rectangular bit windows and fixed-frequency tones.
- At high Eb/N0, more bits are needed to estimate rare errors reliably; zero observed errors do not prove zero BER.
- This is a simulation, not a hardware implementation.

## Possible extensions

- Compare coherent and noncoherent BFSK and BPSK under equal Eb/N0.
- Analyze sensitivity to carrier phase and timing mismatch.
- Investigate spectral occupancy and tone spacing.
- Add fading or a channel coding stage.

## Project context

A first-principles ECE learning project connecting signal orthogonality, correlation, Gaussian noise, and digital communication performance.
