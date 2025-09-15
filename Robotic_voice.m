function ROBO_VOICE = Robotic_voice(to_Convert, sampling_Rate, modulation_freq)
    x = double(to_Convert(:));  
    fs = sampling_Rate;
    f_mod = modulation_freq;

    % Normalize
    x = Normalize(x);

    % --- Step 1: High-pass Filter ---
    [x_padded, N] = PadToPowerOf2(x);
    N_original = length(x);

    X = FFT(x_padded);
    f = (0:N-1) * fs / N;
    HPF = double(f > 100);
    X_hpf = X .* HPF.';

    x_hpf = real(IFFT(X_hpf));
    x_hpf = x_hpf(1:N_original);  % remove padding

    % --- Step 2: Ring modulation ---
    t = (0:N_original-1)' / fs;
    modulator = cos(2 * pi * f_mod * t);
    x_robot = x_hpf .* modulator;

    % --- Step 3: Band-pass Filter ---
    [x_robot_padded, N2] = PadToPowerOf2(x_robot);
    f2 = (0:N2-1) * fs / N2;
    X_robot = FFT(x_robot_padded);
    BPF = double(f2 > 300 & f2 < 3000);
    X_bpf = X_robot .* BPF.';

    x_final = real(IFFT(X_bpf));
    x_final = x_final(1:N_original);  % Remove padding

    % --- Step 4: Normalize Output ---
    x_final = x_final / max(abs(x_final));  % Prevent clipping
    ROBO_VOICE = x_final;

    % --- Step 5: Plot Spectra ---
    figure;
    subplot(3,1,1);
    plot(f, abs(fft(x_padded))); title('🔵 Original Voice Spectrum'); xlim([0 4000]);
    xlabel('Frequency (Hz)'); ylabel('Magnitude');

    subplot(3,1,2);
    plot(f2, abs(fft(x_robot_padded))); title('🟣 After Ring Modulation'); xlim([0 4000]);
    xlabel('Frequency (Hz)'); ylabel('Magnitude');

    subplot(3,1,3);
    plot(f2, abs(fft(x_robot_padded .* BPF.'))); title('🟢 Final Output after Band-Pass'); xlim([0 4000]);
    xlabel('Frequency (Hz)'); ylabel('Magnitude');
end
