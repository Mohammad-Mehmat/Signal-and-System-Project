function x = IFFT(X)
    X = X(:);
    N = length(X);

    if N <= 1
        x = X;
    else
        X_conj = conj(X);
        x_temp = FFT(X_conj);
        x = conj(x_temp) / N;
    end
end
