function signal = apply_reverb(signal, impulse_response)
  impulse_response = stereo_to_mono(impulse_response);
  conv = fftconv(signal, impulse_response); % am făcut produsul de convoluție
  signal = conv / max(abs(conv)); % am normalizat
end
