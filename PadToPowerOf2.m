function [x_padded, N] = PadToPowerOf2(x)
    N_original = length(x);
    N = 2^nextpow2(N_original);
    x_padded = [x; zeros(N - N_original, 1)];
end
