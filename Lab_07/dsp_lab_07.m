% 1. DTFT OF A RECTANGULAR PULSE 
clc; clear all; 
close all; 
n = 0:7;                      % time index 
x = ones(1, 8);               % x(n) = 1 for n = 0 ... 7 
w = linspace(-pi, pi, 1001);  % frequency (rad/sample) 
X = x*exp(-j*n'*w);           % DTFT 
subplot(3,1,1); 
stem(n, x); 
title('x(n)'); 
subplot(3,1,2); 
plot(w/pi, abs(X)); 
title('Magnitude'); 
subplot(3,1,3); 
plot(w/pi, angle(X)); 
title('Phase'); 
xlabel('\omega/\pi'); 
abs(X(501))                   % value at w = 0 




% 2. DTFT OF AN EXPONENTIAL SEQUENCE 
figure(2);

n = 0:49;                     % 50 samples 
x = 0.8.^n;                   % x(n) = 0.8^n 
w = linspace(-pi, pi, 1001); 
X = x*exp(-j*n'*w);           % DTFT 
subplot(3,1,1); 
stem(n, x); 
title('x(n) = 0.8^n'); 
subplot(3,1,2);
plot(w/pi, abs(X));
title('Magnitude'); 
subplot(3,1,3);
plot(w/pi, angle(X));
title('Phase'); 
xlabel('\omega/\pi'); 
abs(X(501))                   % value at w = 0 
abs(X(1001))                  % value at w = pi





% 3. FREQUENCY RESPONSE OF A MOVING-AVERAGE FILTER 
figure(3);

n = 0:4; 
h = [1 1 1 1 1]/5;            % h(n) = 1/5 
w = linspace(-pi, pi, 1001); 
H = h*exp(-j*n'*w);           % frequency response 
m = 0:40; 
x = cos(pi*m/4);              % input 
y = filter(h, 1, x);          % output 
subplot(3,1,1); 
plot(w/pi, abs(H)); 
title('|H|'); 
subplot(3,1,2); 
plot(w/pi, angle(H)); 
title('Phase of H'); 
subplot(3,1,3); 
stem(m, y); 
title('Output y(n)'); 
xlabel('n'); 
