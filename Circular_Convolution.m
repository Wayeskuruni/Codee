%% Circular Convolution in MATLAB
clc;
clear;
close all;

% Example Sequences
x = [1 2 3 4];   % First sequence
h = [1 1 1 5];   % Second sequence

% Length of circular convolution = max(length(x), length(h))
N = max(length(x), length(h));

% Zero padding if necessary
x = [x zeros(1, N-length(x))];
h = [h zeros(1, N-length(h))];

% --- Method 1: Manual Circular Convolution ---
y_manual = zeros(1, N);
for n = 0:N-1
    for m = 0:N-1
        y_manual(n+1) = y_manual(n+1) + x(m+1) * h(mod(n-m, N)+1);
    end
end

% --- Method 2: Using MATLAB built-in function ---
y_builtin = cconv(x, h, N);

% Display results
disp('Input sequence x = '), disp(x);
disp('Impulse response h = '), disp(h);
disp('Circular Convolution (Manual) = '), disp(y_manual);
disp('Circular Convolution (Built-in) = '), disp(y_builtin);

% Plot the results
figure;
stem(0:N-1, y_manual, 'filled', 'LineWidth', 1.5);
title('Circular Convolution Result');
xlabel('n');
ylabel('y[n]');
grid on;
