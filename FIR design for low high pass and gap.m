clc;
clear all;
close all;

% --- Get User Inputs ---
fp = input('Enter the passband freq (Hz): ');
fs = input('Enter the stopband freq (Hz): ');
f = input('Enter the sampling freq (Hz): ');

% --- Calculate Normalized Frequencies ---

wp = 2*fp/f;
ws = 2*fs/f;

% --- Estimate Filter Order (n) ---
W_trans = ws - wp;
n_approx = 6.6 / W_trans;
n = ceil(n_approx); % n is the filter order (N-1)

% Make order n even for a Type 1 filter (odd length)
if rem(n, 2) ~= 0
    n = n + 1; 
end

% --- Create the Hamming Window ---
n1 = n + 1; % Filter length (N)
y = hamming(n1);

% --- (1) Low Pass Filter ---
b_lp = fir1(n, wp, y);
[h_lp, o_lp] = freqz(b_lp, 1, 1024);
m_lp = 20*log10(abs(h_lp));

subplot(2,2,1);
% MODIFIED: Added color 'b' (blue) and LineWidth 2
plot(o_lp/pi, m_lp, 'b', 'LineWidth', 2); 
title('Low-Pass Filter');
ylabel('Gain (dB)');
xlabel('Normalized Frequency (x \pi rad/sample)');
grid on;
ylim([-100, 10]); 

% --- (2) High Pass Filter ---
b_hp = fir1(n, wp, 'high', y); 
[h_hp, o_hp] = freqz(b_hp, 1, 1024);
m_hp = 20*log10(abs(h_hp));

subplot(2,2,2);
% MODIFIED: Added color 'r' (red) and LineWidth 2
plot(o_hp/pi, m_hp, 'r', 'LineWidth', 2);
title('High-Pass Filter');
ylabel('Gain (dB)');
xlabel('Normalized Frequency (x \pi rad/sample)');
grid on;
ylim([-100, 10]);

% --- (3) Band Pass Filter ---
wn_bp = [wp ws];
b_bp = fir1(n, wn_bp, y);
[h_bp, o_bp] = freqz(b_bp, 1, 1024);
m_bp = 20*log10(abs(h_bp));

subplot(2,2,3);
% MODIFIED: Added color 'g' (green) and LineWidth 2
plot(o_bp/pi, m_bp, 'g', 'LineWidth', 2);
title('Band-Pass Filter');
ylabel('Gain (dB)');
xlabel('Normalized Frequency (x \pi rad/sample)');
grid on;
ylim([-100, 10]);

% --- (4) Band Stop Filter ---
wn_bs = [wp ws];
b_bs = fir1(n, wn_bs, 'stop', y);
[h_bs, o_bs] = freqz(b_bs, 1, 1024);
m_bs = 20*log10(abs(h_bs));

subplot(2,2,4);
% MODIFIED: Added color 'k' (black) and LineWidth 2
plot(o_bs/pi, m_bs, 'k', 'LineWidth', 2);
title('Band-Stop Filter');
ylabel('Gain (dB)');
xlabel('Normalized Frequency (x \pi rad/sample)');
grid on;
ylim([-100, 10]);