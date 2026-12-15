clc;
clear;
close all;

Fs = 8000;
t = 0:1/Fs:1-1/Fs;

x = cos(2*pi*1000*t);

plot(t, x);
xlim([0 0.005]);

xlabel('Time (s)');
ylabel('Amplitude');
title('1 kHz Sinusoidal Signal');
grid on;