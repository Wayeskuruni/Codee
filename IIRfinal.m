clc; clear; close all;

% -------- User Inputs --------
fs = input('Enter sampling frequency (Hz): ');
Rp = input('Enter passband ripple (dB): ');
Rs = input('Enter stopband attenuation (dB): ');
T  = 1/fs;

% -------- Filter Specifications --------
fp = {100, 300, [200 300], [150 350]};   % Passband edges
fsb= {200, 250, [150 350], [200 300]};   % Stopband edges
type = {'low','high','bandpass','stop'};
titleName = {'Low-Pass','High-Pass','Band-Pass','Band-Stop'};

figure('Name','Butterworth IIR Filters','NumberTitle','off');

% -------- Loop for All Filters --------
for k = 1:4
    Wp = fp{k}/(fs/2);
    Ws = fsb{k}/(fs/2);

    Omegap = (2/T)*tan(Wp*pi/2);
    Omegas = (2/T)*tan(Ws*pi/2);

    [n,Wc] = buttord(Omegap,Omegas,Rp,Rs,'s');
    [B,A]  = butter(n,Wc,type{k},'s');
    [b,a]  = bilinear(B,A,fs);

    [h,w] = freqz(b,a,1024,fs);

    subplot(2,2,k)
    plot(w,20*log10(abs(h)),'LineWidth',2);
    grid on;
    title(sprintf('%s Butterworth (n=%d)',titleName{k},n))
    xlabel('Frequency (Hz)')
    ylabel('Magnitude (dB)')
    ylim([-80 10])
end

sgtitle('IIR Butterworth Filter Design using Bilinear Transformation');
