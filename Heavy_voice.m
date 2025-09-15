function y = Heavy_voice(x)
    newLen = round(length(x) * 1.5);  % Slower = lower pitch
    y = resample_FFT(x, newLen);
end