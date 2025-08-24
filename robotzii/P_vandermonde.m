function y_interp = P_vandermonde (coef, x_interp)
	% P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
	% coef = [a0, a1, a2, ..., an]'
	% y_interp(i) = P_vandermonde(x_interp(i)), i = 0 : length(x_interp) - 1

	% TODO: Calcualte y_interp using the Vandermonde coefficients
    n = length(coef);
    m = length(x_interp);
    y_interp = zeros(m, 1);

    for i = 1:m
        xi = x_interp(i); % punctul curent
        % am evaluat polinomul în xi
        for j = 1:n
            y_interp(i) = y_interp(i) + coef(j) * xi^(j - 1);
        endfor
    endfor

end
