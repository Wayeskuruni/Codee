%% Manual FFT using Cooley-Tukey Algorithm + Wide Figure Plot
clc;
clear;
close all;

% Example signal: x(n) = [1 2 3 4]
x = [1 2 3 4];
N = length(x);

% --- Bit-reversal permutation ---
n = 0:N-1;
rev = bitrevorder(n+1);   % MATLAB bit-reversal order
X = x(rev);

% --- FFT computation (radix-2 DIT) ---
stages = log2(N);
for s = 1:stages
    m = 2^s;                % FFT size at this stage
    wm = exp(-1j*2*pi/m);   % Twiddle factor
    for k = 1:m:N
        for j = 0:(m/2-1)
            t = wm^j * X(k+j+m/2);
            u = X(k+j);
            X(k+j) = u + t;
            X(k+j+m/2) = u - t;
        end
    end
end

% --- Frequency Axis ---
k = 0:N-1;  % index


% Input Signal
subplot(3,1,1);
stem(n, x, 'filled', 'b', 'LineWidth', 1.5);
title('Input Signal x[n]');
xlabel('n');
ylabel('x[n]');
grid on;

% FFT Magnitude
subplot(3,1,2);
stem(k, abs(X), 'filled', 'r', 'LineWidth', 1.5);
title('FFT Magnitude Spectrum |X[k]|');
xlabel('Frequency index k');
ylabel('|X[k]|');
grid on;

% FFT Phase
subplot(3,1,3);
stem(k, angle(X), 'filled', 'g', 'LineWidth', 1.5);
title('FFT Phase Spectrum ∠X[k]');
xlabel('Frequency index k');
ylabel('Phase (radians)');
grid on;
