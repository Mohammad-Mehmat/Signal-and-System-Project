function y = Echo_voice(x, fs)
    delaySec = 0.3;              % Echo delay in seconds
    decay = 0.6;                 % Echo attenuation
    delaySamples = round(delaySec * fs);

    % Create impulse response for echo
    impulse = zeros(delaySamples * 2 + 1, 1);
    impulse(1) = 1;
    impulse(delaySamples + 1) = decay;
    impulse(delaySamples * 2 + 1) = decay^2;

    % Plot impulse response
    figure;
    stem(impulse, 'filled');
    title('Impulse Response of Echo System');
    xlabel('Sample Index');
    ylabel('Amplitude');
    grid on;

    % Apply echo using convolution
    y = conv(x, impulse);

    % Normalize output
    y = Normalize(y);

    % Time axes for plotting
    t_original = (0:length(x)-1) / fs;
    t_echoed = (0:length(y)-1) / fs;

    % Ploting original signal
    figure;
    subplot(2,1,1);
    plot(t_original, x);
    title('Original Voice Signal');
    xlabel('Time (s)');
    ylabel('Amplitude');
    grid on;

    % Ploting echoed signal
    subplot(2,1,2);
    plot(t_echoed, y);
    title('Voice Signal with Echo');
    xlabel('Time (s)');
    ylabel('Amplitude');
    grid on;
end

