function similarity = cosine_similarity(A, B)
  # TODO: Compute the cosine similarity between two column vectors.
  normalization = norm(A,2) * norm(B,2); % am calculat produsul normelor
  similarity = dot(A,B) / normalization;
end
