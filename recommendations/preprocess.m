function reduced_mat = preprocess(mat, min_reviews)
  # TODO: Remove all user rows from `mat` that have strictly less then `min_reviews` reviews.
  [m,n] = size(mat);
  k = 1; % indexul liniei din reduced_mat
  reduced_mat = [];
  for i= 1:m
    cnt_rev = 0; % contorul pentru reviewurile utilizatorului i

    % am numărat recenziile date de persoana i
    for j= 1:n
      if mat(i,j) ~= 0
       cnt_rev = cnt_rev + 1;
      endif
    endfor

    % dacă are destul reviewuri, am copiat linia în reduced_mat
    if cnt_rev >= min_reviews
      reduced_mat(k, :) = mat(i, :);
      k = k+1;
    endif
  endfor

end
