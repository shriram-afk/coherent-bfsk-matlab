%% Coherent binary frequency shift keying (BFSK) over AWGN
% Base MATLAB implementation: no Communications Toolbox required.
clear; close all; clc;
rng(42);

%% Transmitter
Rb = 1000;                 % bit rate (bits/s)
fs = 32000;                % sampling frequency (Hz)
f0 = 2000; f1 = 4000;       % carrier frequencies (Hz)
N = 100000;
Tb = 1/Rb;
Ns = fs/Rb;                % samples per bit
assert(Ns == round(Ns), 'fs/Rb must be an integer.');
t = (0:Ns-1)/fs;

s0 = sin(2*pi*f0*t);
s1 = sin(2*pi*f1*t);
Eb = sum(s0.^2);           % discrete-time energy
assert(abs(Eb-sum(s1.^2)) < 1e-10, 'Tones must have equal energy.');
assert(abs(sum(s0.*s1)) < 1e-10, 'Tones must be orthogonal.');

bits = randi([0 1], 1, N);
tx = zeros(1, N*Ns);
for i = 1:N
    idx = (i-1)*Ns + (1:Ns);
    if bits(i) == 0
        tx(idx) = s0;
    else
        tx(idx) = s1;
    end
end

%% Noiseless receiver sanity check
% Each column contains one bit's samples.
chunks = reshape(tx, Ns, N);
z0 = s0 * chunks;
z1 = s1 * chunks;
bits_hat = double(z1 > z0);
assert(all(bits_hat == bits), 'Noiseless decoding failed.');
fprintf('Noiseless errors: %d\n', sum(bits_hat ~= bits));

%% AWGN channel and coherent correlation receiver
EbN0dB = 0:2:10;
gamma = 10.^(EbN0dB/10);
BER = zeros(size(gamma));

for k = 1:numel(gamma)
    N0 = Eb/gamma(k);
    rx = tx + sqrt(N0/2)*randn(size(tx));
    chunks = reshape(rx, Ns, N);
    z0 = s0 * chunks;
    z1 = s1 * chunks;
    bits_hat = double(z1 > z0);
    BER(k) = mean(bits_hat ~= bits);
end

%% Theoretical BER for coherent orthogonal BFSK
BER_theory = 0.5*erfc(sqrt(gamma/2));
fprintf('\nEb/N0 (dB)  Simulated BER  Theoretical BER\n');
disp([EbN0dB(:), BER(:), BER_theory(:)]);

%% Visualizations
figure('Name','BFSK reference tones');
subplot(2,1,1);
plot(t*1000,s0,'LineWidth',1.5); grid on;
title('Bit 0: 2 kHz'); xlabel('Time (ms)'); ylabel('Amplitude');
subplot(2,1,2);
plot(t*1000,s1,'LineWidth',1.5); grid on;
title('Bit 1: 4 kHz'); xlabel('Time (ms)'); ylabel('Amplitude');

figure('Name','Coherent BFSK BER');
semilogy(EbN0dB, BER, 'o', 'LineWidth',1.5); hold on;
semilogy(EbN0dB, BER_theory, '-', 'LineWidth',1.5); grid on;
legend('Simulated', 'Theoretical', 'Location','southwest');
xlabel('E_b/N_0 (dB)'); ylabel('Bit error rate');
title('Coherent orthogonal BFSK over AWGN');
