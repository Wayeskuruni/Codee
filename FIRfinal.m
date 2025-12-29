clc;
clear all;
close all;
fp=input('Passband Frequency: ');
fs=input('Stopband Frequency: ');
f=input('Sampling Frequency: ');
wp=2*fp/f;
ws=2*fs/f;
w_trans=ws - wp;
n_approx=6.6/w_trans;
n=ceil(n_approx);

if rem(n,2) ~=0
    n=n+1;
end
L=n+1;
y=hamming(L);
b_lp=fir1(n, wp, y);
[h_lp, o_lp]=freqz(b_lp, 1, 1024);
m_lp=20*log10(abs(h_lp));
subplot(2,2,1);
plot(o_lp/pi, m_lp, 'b', 'LineWidth', 2); 
title('Low-Pass Filter');
ylabel('Gain (dB)');
xlabel('Normalized Frequency (x \pi rad/sample)');
grid on;
ylim([-100, 10]);

subplot(2,2,2);
b_hp=fir1(n, wp,"high", y);
[h_hp, o_hp]=freqz(b_hp, 1, 1024);
m_hp=20*log10(abs(h_hp));
plot(o_hp/pi, m_hp, 'r', 'LineWidth', 2);
title('High pass');
grid on;
ylim([-100,10]);