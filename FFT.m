function X = FFT(x)
    x = x(:);            % Ensure column vector
    N = length(x);

    % Pad to next power of 2 if N is not a power of 2
    if mod(log2(N), 1) ~= 0
        nextPow2 = 2^nextpow2(N);
        x(end+1:nextPow2) = 0;
        N = nextPow2;
    end

    if N <= 1
        X = x;
    else
        % Recursive FFT
        X_even = FFT(x(1:2:end));
        X_odd  = FFT(x(2:2:end));

        W = exp(-2i * pi * (0:N/2-1)' / N);
        X = [X_even + W .* X_odd;
             X_even - W .* X_odd];
    end
end