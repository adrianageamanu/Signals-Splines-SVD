function coef = spline_c2 (x, y)
	% Remember that the indexes in Matlab start from 1, not 0

	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
	% si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
	% si''(x) =                   2ci          + 6di(x - xi)

	% TOOD 1: si(xi) = yi, i = 0 : n - 1

	% TODO 2: s_n-1(xn) = yn

	% TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 0 : n - 1

	% TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 0 : n - 1

	% TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 0 : n - 1

	% TODO 6: s0''(x0) = 0

	% TODO 7: s_n-1''(x_n) = 0

    n = length(x) - 1;
    nr_coef = 4 * n;

    A = sparse(nr_coef, nr_coef); % matricea sistemului sparse
    b = zeros(nr_coef, 1);
    row = 1; % indexul liniei curente în matricea A

    for i = 1:n
        dif = x(i+1) - x(i);
        % si(xi) = yi
        A(row, 4*(i-1)+1) = 1;
        b(row) = y(i);
        row = row + 1;

        % si(x_i+1) = yi+1
        A(row, 4*(i-1)+1:4*(i-1)+4) = [1, dif, dif^2, dif^3];
        b(row) = y(i+1);
        row = row + 1;
    end

    % si'(x_i+1) = s_i+1'(x_i+1)
    for i = 1:n-1
        dif = x(i+1) - x(i);
        A(row, 4*(i-1)+2:4*(i-1)+4) = [1, 2*dif, 3*dif^2];
        A(row, 4*i+2) = -1;
        b(row) = 0;
        row = row + 1;
    end

    % si''(x_i+1) = s_i+1''(x_i+1)
    for i = 1:n-1
        dif = x(i+1) - x(i);
        A(row, 4*(i-1)+3:4*(i-1)+4) = [2, 6*dif];
        A(row, 4*i+3) = -2;
        b(row) = 0;
        row = row + 1;
    end

    % s0''(x0) = 0
    A(row, 3) = 2;
    b(row) = 0;
    row = row + 1;

    % s_n-1''(x_n) = 0
    dif = x(n+1) - x(n);
    A(row, 4*(n-1)+3:4*(n-1)+4) = [2, 6*dif];
    b(row) = 0;

    coef = inv(A) * b; % am rezolvat sistemul

end
