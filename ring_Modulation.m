function modulated = ring_Modulation (to_Modulate,f_mod,t)
    modulator = cos(2 * pi * f_mod * t);
     modulated= to_Modulate .* modulator;
end