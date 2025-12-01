clc; clear; close all;

% --- User Inputs ---
f = @(x) x^3 - x - 2;   % Function
df = @(x) 3*x^2 - 1;    % Derivative of function
x0 = 1.5;               % Initial Guess
tol = 1e-5;             % Tolerance
max_iter = 20;

% --- Newton-Raphson Algorithm ---
fprintf('%-5s %-12s %-12s %-12s %-12s %-12s\n', ...
    'n', 'x_old', 'f(x)', 'f''(x)', 'x_new', 'Error');
fprintf('------------------------------------------------------------------------\n');

for i = 1:max_iter
    fx = f(x0);
    dfx = df(x0);
    
    if dfx == 0
        error('Mathematical Error: Derivative is zero at x = %f', x0);
    end
    
    x_new = x0 - (fx / dfx);
    err = abs(x_new - x0);
    
    % Display row
    fprintf('%-5d %-12.6f %-12.6f %-12.6f %-12.6f %-12.6f\n', ...
        i, x0, fx, dfx, x_new, err);
    
    if err < tol
        fprintf('Convergence occurs the root is approximately: %.6f\n', x_new);
        return;
    end
    
    x0 = x_new;
end

disp('Max iterations reached.');