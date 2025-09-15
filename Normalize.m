function X = Normalize (x)
    if max(abs(x)) > 0
        X = x / max(abs(x));
    end
end