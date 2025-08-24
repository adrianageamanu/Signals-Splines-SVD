function signal = high_pass(signal, fs, cutoff_freq)
  n = length(signal);
  S = fft(signal); % am aplicat transformata Fourier
  f = zeros(n, 1);
  for i = 1:n
    f(i) = (i-1) * fs / n; % vectorul de frecvențe
  endfor

  % am creat masca
  mask = zeros(n, 1);
    for i = 1:n
      freq = f(i);
      if freq > cutoff_freq
            mask(i) = 1;
        else
            mask(i) = 0;
      endif
    endfor

    for i = 1:floor(n/2)
       mask(n - i + 1) = mask(i); % am făcut masca simetrică
    endfor

    S_filtered = S .* mask; % am aplicat masca folosinf produsul Hadamard
    signal = ifft(S_filtered); % am recuperat semnanul folosind inversa transformatei
    signal = signal / max(abs(signal)); % am normalizat

end
