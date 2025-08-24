function y_interp = P_spline (coef, x, x_interp)
	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3, i = 0 : n - 1
	% coef = [a0, b0, c0, d0, a1, b1, c1, d1, ..., an-1, bn-1, cn-1, dn-1]
	% x = [x0, x1, ..., xn]
	% y_interp(i) = P_spline(x_interp(i)), i = 0 : length(x_interp) - 1
	% Be careful! Indexes in Matlab start from 1, not 0

	% TODO: Calculate y_interp using the Spline coefficients
    n = length(x) - 1;
    y_interp = zeros(length(x_interp), 1);

    j = 1; % indexul intervalului curent
    for i = 1:length(x_interp)
        xi = x_interp(i); % punctul în care evaluăm splineul

        % am găsit intervalul în care se află xi
        while xi > x(j+1) && j < n
            j = j + 1;
        endwhile

        dif = xi - x(j);
        % am extras coeficienții spline-ului
        a = coef(4*j - 3);
        b = coef(4*j - 2);
        c = coef(4*j - 1);
        d = coef(4*j);
        y_interp(i) = a + b*dif + c*dif^2 + d*dif^3;
    endfor
end
