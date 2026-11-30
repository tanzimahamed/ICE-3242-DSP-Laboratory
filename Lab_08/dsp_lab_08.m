% Program 1: FIR low-pass, high-pass and band-pass filters 
clc; clear all; close all; 
fs = 1000; N = 50;                        % sampling freq (Hz), order 
h1 = fir1(N, 150/(fs/2));                 % low-pass,  fc = 150 Hz 
h2 = fir1(N, 300/(fs/2), 'high');         % high-pass, fc = 300 Hz 
h3 = fir1(N, [100 200]/(fs/2));           % band-pass, 100-200 Hz 
[H1, f] = freqz(h1, 1, 512, fs);          % frequency responses 
H2 = freqz(h2, 1, 512, fs); 
H3 = freqz(h3, 1, 512, fs); 
subplot(2,2,1); 
plot(f, 20*log10(abs(H1))); 
title('Low-pass FIR'); 
subplot(2,2,2); 
plot(f, 20*log10(abs(H2))); 
title('High-pass FIR'); 
subplot(2,2,3); 
plot(f, 20*log10(abs(H3))); 
title('Band-pass FIR'); 
subplot(2,2,4); 
plot(f, unwrap(angle(H1))); 
title('Low-pass phase');



% Program 2: Butterworth and Chebyshev Type I IIR filters 
figure(2);
fs = 1000; Wn = 150/(fs/2);               % fc = 150 Hz -> Wn = 0.3 
[b1, a1] = butter(4, Wn);                 % Butterworth, order 4 
[b2, a2] = cheby1(4, 1, Wn);              % Chebyshev I, 1 dB ripple 
r = abs([roots(a1) roots(a2)])            % pole radii: all < 1 = stable 
[H1, f] = freqz(b1, a1, 512, fs); 
H2 = freqz(b2, a2, 512, fs); 
subplot(2,1,1); 
plot(f, 20*log10(abs([H1 H2]))); 
title('Magnitude (dB)'); 
legend('Butterworth', 'Chebyshev I'); 
subplot(2,2,3); 
zplane(b1, a1); 
title('Butterworth'); 
subplot(2,2,4); 
zplane(b2, a2); 
title('Chebyshev I');




% Program 3: filtering a test signal with FIR and IIR filters 
figure(3);
fs = 1000; t = (0:999)/fs;                % 1 s of data 
s = sin(2*pi*50*t);                       % wanted 50 Hz tone 
x = s + 0.5*sin(2*pi*250*t) + 0.4*sin(2*pi*400*t);  % + unwanted tones 
h = fir1(50, 0.3);                        % FIR low-pass, 150 Hz 
[b, a] = cheby1(5, 1, 0.3);               % IIR low-pass, 150 Hz 
y1 = filter(h, 1, x);                     % FIR output 
y2 = filter(b, a, x);                     % IIR output 
T = [0 0.2 -2 2];                         % show the first 0.2 s 
subplot(3,1,1); plot(t, x); 
axis(T); 
title('Input x(n)'); 
subplot(3,1,2); 
plot(t, y1, t, s, 'r--'); 
axis(T); 
title('FIR output'); 
subplot(3,1,3); 
plot(t, y2, t, s, 'r--'); 
axis(T); title('IIR output');