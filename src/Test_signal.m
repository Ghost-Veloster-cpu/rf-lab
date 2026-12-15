clc;
clear;
close all;

% Sample one second of a unit-amplitude cosine.
Fs = 8000;                 % Sampling frequency (Hz)
f0 = 1000;                 % Tone frequency (Hz)
t = 0:1/Fs:1-1/Fs;
x = cos(2*pi*f0*t);

% FFT bin k represents k*Fs/N Hz. Here Fs/N = 1 Hz, so the tone
% falls exactly on bin 1000 (MATLAB array index 1001).
N = length(x);
X = fft(x);
f = (0:floor(N/2))*Fs/N;

% Divide by N to normalize the FFT magnitude. For a real cosine,
% positive and negative frequencies each carry half its amplitude.
% Combine each pair by doubling the positive-frequency magnitude.
% DC and, for even N, the Nyquist bin have no separate partner.
A = abs(X(1:length(f)))/N;
if mod(N, 2) == 0
    A(2:end-1) = 2*A(2:end-1);
else
    A(2:end) = 2*A(2:end);
end

figure;
subplot(2,1,1);
plot(t*1000, x, 'o-', 'LineWidth', 1.2, 'MarkerSize', 4);
xlim([0 5]);
xlabel('Time (ms)');
ylabel('Amplitude');
title('1 kHz cosine: first five cycles');
grid on;

subplot(2,1,2);
plot(f, A, 'LineWidth', 1.2);
xlim([0 Fs/2]);
xlabel('Frequency (Hz)');
ylabel('Amplitude');
title('Single-sided amplitude spectrum: full one-second recording');
grid on;
