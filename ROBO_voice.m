%% 🎙️ Robot Voice with FFT Filters and Ring Modulation
clear; clc; close all;


fs = 44100; duration = 4;
recObj = audiorecorder(fs, 16, 1);
fprintf('🎙️ Speak clearly for %d seconds...\n', duration);
recordblocking(recObj, duration);
x = getaudiodata(recObj);
x = x(:);

if max(abs(x)) > 0
    x = x / max(abs(x));
end

X = fft(x);
N = length(X);
f = (0:N-1) * fs/N;
HPF = double(f > 100);  % High-pass above 100 Hz
X_hpf = X .* HPF';
x_hpf = real(ifft(X_hpf));

%Ring Modulation (Robot Effect)
f_mod = 90;  % Modulation frequency (robot tone)
t = (0:length(x_hpf)-1)' / fs;
modulator = cos(2 * pi * f_mod * t);
x_robot = x_hpf .* modulator;

X_robot = fft(x_robot);
BPF = double(f > 300 & f < 3000);
X_bpf = X_robot .* BPF';
x_final = real(ifft(X_bpf));

sound(x, fs);
pause(5);
% 6. Play Result
fprintf('🔊 Playing robotic voice...\n');
sound(x_final, fs);
audiowrite('robot_voice_fft_filtered.wav', x_final, fs);

% 7. Plot Spectrums
subplot(3,1,1);
plot(f, abs(fft(x))); title('🔵 Original Voice Spectrum'); xlim([0 4000]);
xlabel('Frequency (Hz)'); ylabel('Magnitude');

subplot(3,1,2);
plot(f, abs(fft(x_robot))); title('🟣 After Ring Modulation'); xlim([0 4000]);
xlabel('Frequency (Hz)'); ylabel('Magnitude');

subplot(3,1,3);
plot(f, abs(fft(x_final))); title('🟢 Final Output after Band-Pass'); xlim([0 4000]);
xlabel('Frequency (Hz)'); ylabel('Magnitude');
