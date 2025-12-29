clc;
clear;
close all;

% --- Common Filter Specifications ---
fs = 1200;              % Sampling frequency in Hz
T = 1/fs;               % Sampling period
Rp = 10;                 % Passband ripple in dB 
Rs = 50;                % Stopband attenuation in dB

% --- 1. Low-Pass Filter Design ---
fp_low = 100;           
fs_low = 200;           %

% Normalize digital frequencies
Wp_low = fp_low / (fs / 2);
Ws_low = fs_low / (fs / 2);

% Pre-warp frequencies to analog domain (rad/s)
% Omega = (2/T) * tan(W*pi / 2)
Omegap_low = (2/T) * tan(Wp_low * pi / 2);
Omegas_low = (2/T) * tan(Ws_low * pi / 2);

% Find analog filter order and cutoff
[n_low, Omegac_low] = buttord(Omegap_low, Omegas_low, Rp, Rs, 's');

% Get analog filter (transfer function) coefficients
[B_low, A_low] = butter(n_low, Omegac_low, 'low', 's');

% Apply Bilinear Transformation
[b_low, a_low] = bilinear(B_low, A_low, fs);

% --- 2. High-Pass Filter Design ---
fp_high = 300;          % Digital passband edge frequency (Hz)
fs_high = 250;          % Digital stopband edge frequency (Hz)

% Normalize
Wp_high = fp_high / (fs / 2);
Ws_high = fs_high / (fs / 2);

% Pre-warp
Omegap_high = (2/T) * tan(Wp_high * pi / 2);
Omegas_high = (2/T) * tan(Ws_high * pi / 2);

% Find analog filter order and cutoff
[n_high, Omegac_high] = buttord(Omegap_high, Omegas_high, Rp, Rs, 's');

% Get analog filter coefficients
[B_high, A_high] = butter(n_high, Omegac_high, 'high', 's');

% Apply Bilinear Transformation
[b_high, a_high] = bilinear(B_high, A_high, fs);

% --- 3. Band-Pass Filter Design ---
fp_pass = [200, 300];   % Digital passband edge frequencies (Hz)
fs_pass = [150, 350];   % Digital stopband edge frequencies (Hz)

% Normalize
Wp_pass = fp_pass / (fs / 2);
Ws_pass = fs_pass / (fs / 2);

% Pre-warp
Omegap_pass = (2/T) * tan(Wp_pass * pi / 2);
Omegas_pass = (2/T) * tan(Ws_pass * pi / 2);

% Find analog filter order and cutoff
[n_pass, Omegac_pass] = buttord(Omegap_pass, Omegas_pass, Rp, Rs, 's');

% Get analog filter coefficients
[B_pass, A_pass] = butter(n_pass, Omegac_pass, 'bandpass', 's');

% Apply Bilinear Transformation
[b_pass, a_pass] = bilinear(B_pass, A_pass, fs);

% --- 4. Band-Stop Filter Design ---
fp_stop = [150, 350];   % Digital passband edge frequencies (Hz)
fs_stop = [200, 300];   % Digital stopband edge frequencies (Hz)

% Normalize
Wp_stop = fp_stop / (fs / 2);
Ws_stop = fs_stop / (fs / 2);

% Pre-warp
Omegap_stop = (2/T) * tan(Wp_stop * pi / 2);
Omegas_stop = (2/T) * tan(Ws_stop * pi / 2);

% Find analog filter order and cutoff
[n_stop, Omegac_stop] = buttord(Omegap_stop, Omegas_stop, Rp, Rs, 's');

% Get analog filter coefficients
[B_stop, A_stop] = butter(n_stop, Omegac_stop, 'stop', 's');

% Apply Bilinear Transformation
[b_stop, a_stop] = bilinear(B_stop, A_stop, fs);


% --- Plotting the Frequency Responses ---
figure('Name', 'IIR Filter Designs with Bilinear Transformation', 'NumberTitle', 'off');

% Plot Low-pass
subplot(2, 2, 1);
[h_low, w_low] = freqz(b_low, a_low, 1024, fs);
plot(w_low, 20*log10(abs(h_low)), 'g', 'lineWidth', 2);
title(sprintf('Low-Pass Butterworth (n=%d)', n_low));
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
ylim([-60, 10]);

% Plot High-pass
subplot(2, 2, 2);
[h_high, w_high] = freqz(b_high, a_high, 1024, fs);
plot(w_high, 20*log10(abs(h_high)), 'r', 'lineWidth', 2);
title(sprintf('High-Pass Butterworth (n=%d)', n_high));
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
ylim([-60, 5]);

% Plot Band-pass
subplot(2, 2, 3);
[h_pass, w_pass] = freqz(b_pass, a_pass, 1024, fs);
plot(w_pass, 20*log10(abs(h_pass)), 'b', 'lineWidth', 2);
title(sprintf('Band-Pass Butterworth (n=%d)', n_pass));
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
ylim([-60, 5]);

% Plot Band-stop
% Plot Band-stop
subplot(2, 2, 4);
[h_stop, w_stop] = freqz(b_stop, a_stop, 1024, fs);
plot(w_stop, 20*log10(abs(h_stop)), 'm', 'lineWidth', 2);
title(sprintf('Band-Stop Butterworth (n=%d)', n_stop));
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
grid on;
ylim([-300, 10]);


sgtitle('IIR Butterworth Filter Design using Bilinear Transformation');
