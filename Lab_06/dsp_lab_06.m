
% 1. ROC OF THE Z-TRANSFORM OF 0.7^n u(n)

clc; clear all; 
close all;

figure(1);
a = 0.7;                  % x(n) = 0.7^n u(n), ROC: |z| > 0.7
n = 0:30;
S1 = cumsum((a/1.0).^n);  % running sum at z = 1 (inside ROC)
S2 = cumsum((a/0.5).^n);  % running sum at z = 0.5 (outside ROC)

subplot(2,1,1); stem(n, S1, 'filled'); 
grid on; 
xlabel('n');
title('z = 1 (inside the ROC): the sum settles');
subplot(2,1,2); stem(n, S2, 'filled'); 
grid on; xlabel('n');
title('z = 0.5 (outside the ROC): the sum keeps growing');
fprintf('Last sums: %.4f and %.1f\n', S1(end), S2(end));



% 2. POLES, ZEROS, STABILITY AND IMPULSE RESPONSE
figure(2)
b = [1 0.5 0];         % System 1: top of H(z), same length as a
a = [1 -0.9 0.81];     % System 1: bottom of H(z)
z = roots(b)           % zeros
p = roots(a)           % poles
r = abs(p)             % pole distances: all below 1 = STABLE
t = 0:0.01:2*pi;       % angles for drawing the unit circle
subplot(1,2,1);
plot(cos(t),sin(t),'k--', real(z),imag(z),'bo', real(p),imag(p),'rx');
axis equal; grid on; title('Pole-zero plot');
h = filter(b, a, [1 zeros(1,39)]); % impulse response, n = 0 ... 39
subplot(1,2,2); stem(0:39, h, 'filled'); grid on; xlabel('n');
title('Impulse response h(n)');
                      





% 3. EFFECT OF POLE LOCATION ON THE IMPULSE RESPONSE

figure(3);

p = [0.5 0.9 -0.8 1 -1 1.05]; % six pole positions
n = 0:30;
for k = 1:6
    h = filter(1, [1 -p(k)], [1 zeros(1,30)]); % H(z) = 1/(1 - p z^-1)
    subplot(2,3,k); stem(n, h, 'filled'); grid on; xlabel('n');
    title(['Pole at z = ' num2str(p(k))]);
end




% 4. INVERSE Z-TRANSFORM BY PARTIAL FRACTIONS

figure(4);

n = 0:20;
h = filter(1, [1 -1.3 0.4], [1 zeros(1,20)]);   % h(n) from MATLAB
hc = (8/3)*0.8.^n - (5/3)*0.5.^n;               % h(n) from the formula
stem(n, h, 'filled'); hold on; plot(n, hc, 'r--'); 
hold off; grid on;
legend('filter', 'partial fractions'); 
xlabel('n');
title('Both methods give the same h(n)');
fprintf('Largest difference = %g\n', max(abs(h - hc)));





