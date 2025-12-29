%% DSP Lab-1 by Oyon
clc; 
clear; 
close all;

%% DFT
x = [1 1 2 2 3 3];  
N = length(x);
X = zeros(1,N);

for k = 0:N-1
    for n = 0:N-1
        X(k+1) = X(k+1) + x(n+1)*exp(-1j*2*pi*k*n/N);
    end
end



figure;
subplot(2,1,1); 
stem(0:N-1, x, 'filled');
title('Input Sequence x(n)'); 
xlabel('n'); 
ylabel('x(n)');

subplot(2,1,2); 
stem(0:N-1, abs(X), 'filled');
title('Magnitude of DFT |X(k)|'); 
xlabel('k'); 
ylabel('|X(k)|');

%% IDFT 
Xk = [3 2+1i 1 2-1i];  
N2 = length(Xk);
xn = zeros(1,N2);

for n = 0:N2-1
    for k = 0:N2-1
        xn(n+1) = xn(n+1) + Xk(k+1)*exp(1j*2*pi*k*n/N2);
    end
    xn(n+1) = xn(n+1)/N2;
end

figure;
subplot(2,1,1); 
stem(0:N2-1, real(Xk),'filled'); 
hold on;
stem(0:N2-1, imag(Xk),'r--','filled');
title('Given Sequence X(k)'); 
xlabel('k'); 
ylabel('X(k)'); 
legend('Real','Imag');

subplot(2,1,2); 
stem(0:N2-1, real(xn), 'filled');
title('Reconstructed x(n) from IDFT'); 
xlabel('n'); 
ylabel('x(n)');
