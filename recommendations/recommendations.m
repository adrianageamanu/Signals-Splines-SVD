function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  # TODO: Get the best `num_recoms` recommandations similar with 'liked_theme'.
  mat = read_mat(path);
  reduced_mat = preprocess(mat, min_reviews);

  [U, S, V] = svds(reduced_mat, num_features); % am aplicat svd
  V = V'; % am transpus pentru a avea vectorii pe coloane

  num_themes = size(V, 2);
  similarities = zeros(1, num_themes);
  liked_vector = V(:, liked_theme); % vectorul asociat liked theme-ului

  % am calculat cosine similarity între fiecare temă și tema preferată
  for i = 1:num_themes
    similarities(i) = cosine_similarity(V(:, i), liked_vector);
  endfor

  % am construit lista de indici ai temelor diferite de cea preferată
  indices = [];
  for i = 1:num_themes
    if i ~= liked_theme
      indices(end + 1) = i;
    endif
  endfor

  % am extras similaritățile pentru toate temele în afară de liked theme
  sims = zeros(1, length(indices));
  for i = 1:length(indices)
    sims(i) = similarities(indices(i));
  endfor

  [~, sort_idx] = sort(sims, 'descend'); % am sortat descrescător după similaritate

  % am selectat cele mai bune num_recoms teme
  recoms = zeros(1, num_recoms);
  for i = 1:num_recoms
    recoms(i) = indices(sort_idx(i));
  endfor

end

