function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients
    n = length(x);
    P = ones(n, n);
    for i= 1:n
      for j= 2:n
        P(i,j)= x(i)^(j-1); % am construit matricea Vandermonde
      endfor
    endfor

    coef = inv(P) * y; % am rezolvat sistemul

endfunction
