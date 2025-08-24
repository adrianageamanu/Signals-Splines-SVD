function [S f t] = spectrogram(signal, fs, window_size)
	S = 0;
  f = 0;
  t = 0;

  n = length(signal);
  num_windows = floor(n / window_size); % numărul de ferestre
  S = zeros(window_size, num_windows);
  hann_window = hanning(window_size);

  for i = 1:num_windows
    % am detrminat capetele ferestrei curente
    start_point = (i - 1) * window_size + 1;
    end_point = start_point + window_size - 1;

    window = signal(start_point:end_point); % am extras fereastra curentă din semnal
    hanned = zeros(window_size, 1);

    for j = 1:window_size
      hanned(j) = window(j) * hann_window(j); % am aplicat Hann
    endfor

    F = fft(hanned, 2 * window_size);
    S(:, i) = abs(F(1:window_size)); % am păstrat doar prima jumătate
  endfor

  % vectorul de frecvențe
  f = zeros(window_size, 1);
  for i = 0:window_size-1
    f(i + 1) = i * fs / (2* window_size);
  endfor

  % vectorul de timp
  t = zeros(num_windows, 1);
  for i = 1:num_windows
    t(i) = (i-1) * window_size / fs;
  endfor

end
