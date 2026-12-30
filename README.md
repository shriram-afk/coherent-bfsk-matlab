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

## BER analysis

The theoretical bit error rate for coherent orthogonal BFSK is:

`Pb = 0.5 * erfc(sqrt(Eb / (2*N0)))`

The MATLAB script compares simulated BER with this theoretical curve over an Eb/N0 range of 0 to 10 dB. Simulation results will be added as the project progresses.

## Running the simulation

Open [bfsk_simulator.m](bfsk_simulator.m) in MATLAB and run it. The script plots the reference tones and the simulated and theoretical BER.

The receiver currently assumes perfect phase and timing synchronization, and the channel model is limited to AWGN.
