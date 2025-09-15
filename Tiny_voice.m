function y = Tiny_voice(x)
    newLen = round(length(x) * 0.7);  % Faster = higher pitch
    y = resample_FFT(x, newLen);
    y=Normalize(y);
end
