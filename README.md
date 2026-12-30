# Coherent BFSK in MATLAB

I built this project to understand how a digital communication system works, from generating random bits to recovering them in the presence of noise.

The modulation and demodulation are implemented directly in MATLAB, without using the Communications Toolbox.

## Implementation

- Generate 100,000 random bits.
- Transmit a 2 kHz tone for bit 0 and a 4 kHz tone for bit 1.
- Add white Gaussian noise at different Eb/N0 values.
- Recover each bit by correlating the received signal with both reference tones.
- Calculate the BER and compare it with the theoretical curve.

The bit rate is 1 kbps and the sampling frequency is 32 kHz, giving 32 samples per bit. Both reference tones have equal energy and are orthogonal over a bit interval.

## Results

![BER vs Eb/N0](results/ber_reference.png)

The theoretical bit error rate for coherent orthogonal BFSK is

$$P_b = \frac{1}{2}\operatorname{erfc}\left(\sqrt{\frac{E_b}{2N_0}}\right)$$

At 4 dB, the reference simulation gave a BER of 0.05614, compared with the theoretical value of 0.05650.

The plot shows an independent Python verification of the algorithm. The revised MATLAB script has not yet been run in MATLAB.

## Running the simulation

Open [bfsk_simulator.m](bfsk_simulator.m) in MATLAB and run it. The script plots the reference tones and the simulated and theoretical BER.

The receiver currently assumes perfect phase and timing synchronization, and the channel model is limited to AWGN.
