clc; clear; close all;

% 1. Signals
fs = 1000;  t = 0:1/fs:1-1/fs;
clean = sin(2*pi*50*t);              % wanted signal
noise = 0.5*sin(2*pi*200*t);         % unwanted signal
x = clean + noise;

% 2. Filters
b = fir1(50, 100/(fs/2));            % FIR
[bi, ai] = butter(4, 100/(fs/2));    % IIR
y  = filter(b, 1, x);
yi = filter(bi, ai, x);

% 3. How much is the noise reduced?
atten = @(num,den) 20*log10(std(noise)/std(filter(num,den,noise)));
fprintf('Noise reduction: FIR %.1f dB, IIR %.1f dB\n', atten(b,1), atten(bi,ai));

% 4. FIR with fewer bits
ref = clean(76:975);                 % allows for 25-sample delay
snr_db = @(s) 10*log10(sum(ref.^2)/sum((s(101:end)-ref).^2));
bits = [4 8 12 16];  result = zeros(size(bits));
for k = 1:length(bits)
    q = 2^-(bits(k)-1);
    result(k) = snr_db(filter(round(b/q)*q, 1, x));
    fprintf('%2d bits: SNR = %.1f dB\n', bits(k), result(k));
end
fprintf('Before filtering: 6.0 dB, full precision: %.1f dB\n', snr_db(y));

% 5. Graphs
figure; plot(t, x, t, y, t, yi); xlim([0.1 0.2]);
legend('Noisy','FIR','IIR'); xlabel('Time (s)');
figure; plot(bits, result, '-o'); xlabel('Bits'); ylabel('SNR (dB)');
figure; freqz(b, 1);
figure; freqz(bi, ai);