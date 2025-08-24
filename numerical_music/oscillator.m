function x = oscillator(freq, fs, dur, A, D, S, R)
  num = round(dur * fs); % numărul total de eșantioane
  t = zeros(num,1);
  for i = 1:num
    t(i) = (i-1)/fs; % vectorul de frecvențe
  endfor

  % am calculat sine wave-ul
  sine_wave = zeros(num,1);
  for i = 1:num
    sine_wave(i) = sin(2 * pi * freq * t(i));
  endfor

  % am calcuat numărul de eșantioane pentru fiecare parametru
  num_attack_samples = floor(A * fs);
  num_decay_samples = floor(D * fs);
  num_release_samples = floor(R * fs);
  num_sustain_samples = num - num_attack_samples - num_decay_samples - num_release_samples;

  % envelope-ul pentru attack
  attack_envelope = zeros(num_attack_samples, 1);
  for i = 1:num_attack_samples
      attack_envelope(i) = (i - 1) / (num_attack_samples-1);
  endfor

  % envelope-ul pentru decay
  decay_envelope = zeros(num_decay_samples, 1);
  for i = 1:num_decay_samples
      decay_envelope(i) = 1 + (S-1) / (num_decay_samples-1) * (i-1);
  endfor

  % envelope-ul pentru sustain
  sustain_envelope = ones(num_sustain_samples, 1) * S;

  % envelope-ul pentru release
  release_envelope = zeros(num_release_samples, 1);
  for i = 1:num_release_samples
    release_envelope(i) = S - (S * (i - 1)) / (num_release_samples - 1);
  endfor

  % am concatenat toate envelope-urile
  envelope = [attack_envelope; decay_envelope; sustain_envelope; release_envelope];
  % am aplicat envelope-ul sine wave-ului
  x = sine_wave .* envelope;

end
