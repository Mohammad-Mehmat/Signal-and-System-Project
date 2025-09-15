function y = resample_FFT(x, targetLen)
    % x         : input signal (column vector)
    % targetLen : desired output length after resampling
    
    x = double(x(:));  % Ensure column vector
    N = length(x);

    % Compute FFT using custom FFT
    X = FFT(x);

    % Shift zero frequency to center
    X_shifted = fftshift(X);

    % Zero-padding or cutting in frequency domain
    if targetLen > N
        pad = targetLen - N;
        halfPad = floor(pad / 2);
        X_resampled = [zeros(halfPad,1); X_shifted; zeros(pad - halfPad,1)];
        operation = 'Upsampling (Zero-padding)';
    else
        cut = N - targetLen;
        halfCut = floor(cut / 2);
        X_resampled = X_shifted(halfCut + 1 : end - (cut - halfCut));
        operation = 'Downsampling (Spectral truncation)';
    end

    % Inverse shift and IFFT
    X_resampled = ifftshift(X_resampled);
    y = real(IFFT(X_resampled));

    % Normalize to match amplitude
    y = y * (targetLen / N);

    % =============== ENHANCED PLOTTING ===============
    
    % Compute spectra for plotting first
    X_fft = FFT(x);
    Y_fft = FFT(y);
    
    % Create time axes (ensure correct lengths)
    t_x = (0:length(x)-1) / length(x);
    t_y = (0:length(y)-1) / length(y);
    
    % Create frequency axes (ensure correct lengths)
    f_x = linspace(-0.5, 0.5, length(X_fft));
    f_y = linspace(-0.5, 0.5, length(Y_fft));
    
    % Create comprehensive plot
    figure('Position', [100, 100, 1200, 800]);
    sgtitle(sprintf('FFT-Based Resampling: %s (N=%d → %d)', operation, length(x), length(y)), ...
            'FontSize', 14, 'FontWeight', 'bold');
    
    % ---- Time Domain Comparison ----
    subplot(3,2,1);
    plot(t_x, x, 'b-', 'LineWidth', 1.5);
    title(sprintf('Original Signal (N = %d)', length(x)));
    xlabel('Normalized Time');
    ylabel('Amplitude');
    grid on;
    axis tight;
    
    subplot(3,2,2);
    plot(t_y, y, 'r-', 'LineWidth', 1.5);
    title(sprintf('Resampled Signal (N = %d)', length(y)));
    xlabel('Normalized Time');
    ylabel('Amplitude');
    grid on;
    axis tight;
    
    % ---- Frequency Domain (Magnitude) ----
    subplot(3,2,3);
    plot(f_x, abs(fftshift(X_fft)), 'b-', 'LineWidth', 1.5);
    title('Original Spectrum (Magnitude)');
    xlabel('Normalized Frequency');
    ylabel('|Magnitude|');
    grid on;
    xlim([-0.5, 0.5]);
    
    subplot(3,2,4);
    plot(f_y, abs(fftshift(Y_fft)), 'r-', 'LineWidth', 1.5);
    title('Resampled Spectrum (Magnitude)');
    xlabel('Normalized Frequency');
    ylabel('|Magnitude|');
    grid on;
    xlim([-0.5, 0.5]);
    
    % ---- Frequency Domain (Phase) ----
    subplot(3,2,5);
    plot(f_x, angle(fftshift(X_fft)), 'b-', 'LineWidth', 1.5);
    title('Original Spectrum (Phase)');
    xlabel('Normalized Frequency');
    ylabel('Phase (radians)');
    grid on;
    xlim([-0.5, 0.5]);
    ylim([-pi, pi]);
    
    subplot(3,2,6);
    plot(f_y, angle(fftshift(Y_fft)), 'r-', 'LineWidth', 1.5);
    title('Resampled Spectrum (Phase)');
    xlabel('Normalized Frequency');
    ylabel('Phase (radians)');
    grid on;
    xlim([-0.5, 0.5]);
    ylim([-pi, pi]);
    
    % ---- Additional Information Display ----
    % Add text box with resampling information
    info_str = {
        sprintf('Resampling Ratio: %.3f', length(y)/length(x));
        sprintf('Length Change: %d → %d samples', length(x), length(y));
        sprintf('Operation: %s', operation);
        sprintf('Amplitude Scaling: %.4f', length(y)/length(x));
    };
    
    % Add text annotation
    annotation('textbox', [0.02, 0.02, 0.25, 0.15], 'String', info_str, ...
               'BackgroundColor', 'white', 'EdgeColor', 'black', ...
               'FontSize', 9, 'FontWeight', 'bold');
    
    % =============== OPTIONAL: DETAILED ANALYSIS PLOT ===============
    
    % Create second figure for detailed frequency analysis
    figure('Position', [200, 200, 1000, 600]);
    sgtitle('Detailed Frequency Domain Analysis', 'FontSize', 14, 'FontWeight', 'bold');
    
    % Overlayed magnitude spectra
    subplot(2,2,1);
    plot(f_x, abs(fftshift(X_fft)), 'b-', 'LineWidth', 2, 'DisplayName', 'Original');
    hold on;
    plot(f_y, abs(fftshift(Y_fft)), 'r--', 'LineWidth', 2, 'DisplayName', 'Resampled');
    title('Magnitude Spectra Comparison');
    xlabel('Normalized Frequency');
    ylabel('|Magnitude|');
    legend('show', 'Location', 'best');
    grid on;
    xlim([-0.5, 0.5]);
    
    % Log-scale magnitude
    subplot(2,2,2);
    semilogy(f_x, abs(fftshift(X_fft)) + eps, 'b-', 'LineWidth', 2, 'DisplayName', 'Original');
    hold on;
    semilogy(f_y, abs(fftshift(Y_fft)) + eps, 'r--', 'LineWidth', 2, 'DisplayName', 'Resampled');
    title('Magnitude Spectra (Log Scale)');
    xlabel('Normalized Frequency');
    ylabel('|Magnitude| (log)');
    legend('show', 'Location', 'best');
    grid on;
    xlim([-0.5, 0.5]);
    
    % Phase difference (if same length after interpolation)
    subplot(2,2,3);
    if length(x) == length(y)
        phase_diff = angle(fftshift(Y_fft)) - angle(fftshift(X_fft));
        plot(f_x, phase_diff, 'g-', 'LineWidth', 1.5);
        title('Phase Difference (Resampled - Original)');
        ylabel('Phase Difference (radians)');
    else
        % Interpolate for comparison if different lengths
        f_common = linspace(-0.5, 0.5, min(length(x), length(y)));
        X_interp = interp1(f_x, angle(fftshift(X_fft)), f_common, 'linear', 0);
        Y_interp = interp1(f_y, angle(fftshift(Y_fft)), f_common, 'linear', 0);
        plot(f_common, Y_interp - X_interp, 'g-', 'LineWidth', 1.5);
        title('Phase Difference (Interpolated for Comparison)');
        ylabel('Phase Difference (radians)');
    end
    xlabel('Normalized Frequency');
    grid on;
    xlim([-0.5, 0.5]);
    
    % Energy comparison
    subplot(2,2,4);
    energy_original = sum(abs(X_fft).^2);
    energy_resampled = sum(abs(Y_fft).^2);
    bar([1, 2], [energy_original, energy_resampled], 'FaceColor', [0.7, 0.7, 0.9]);
    set(gca, 'XTickLabel', {'Original', 'Resampled'});
    title('Signal Energy Comparison');
    ylabel('Total Energy');
    grid on;
    
    % Add energy ratio text
    energy_ratio = energy_resampled / energy_original;
    text(1.5, max(energy_original, energy_resampled) * 0.8, ...
         sprintf('Ratio: %.4f', energy_ratio), ...
         'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    
    % Display summary statistics
    fprintf('\n=== FFT Resampling Summary ===\n');
    fprintf('Original length: %d samples\n', length(x));
    fprintf('Target length: %d samples\n', length(y));
    fprintf('Resampling ratio: %.4f\n', length(y)/length(x));
    fprintf('Operation: %s\n', operation);
    fprintf('Energy preservation ratio: %.6f\n', energy_ratio);
    fprintf('Max amplitude - Original: %.4f\n', max(abs(x)));
    fprintf('Max amplitude - Resampled: %.4f\n', max(abs(y)));
    fprintf('=============================\n\n');
    
end