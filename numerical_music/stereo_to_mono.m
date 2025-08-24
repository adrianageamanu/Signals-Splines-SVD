function mono = stereo_to_mono(stereo)
  mono = stereo;

  % Normalize
  mono = mean(stereo,2); % am calculat media pe fiecare rând
  mono = mono / max(abs(mono));
end
