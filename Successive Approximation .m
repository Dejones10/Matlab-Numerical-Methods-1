clc; clear; close all;

% --- User Inputs ---
% Solving x^3 - x - 2 = 0
% Rearranging to x = (x + 2)^(1/3) ensures convergence if |g'(x)| < 1
g = @(x) (x + 2)^(1/3); 
x0 = 1.5;               % Initial Guess
tol = 1e-5;             % Tolerance
max_iter = 20;

% --- Successive Approximation Algorithm ---
fprintf('%-5s %-12s %-12s %-12s\n', ...
    'n', 'x_old', 'x_new', 'Error');
fprintf('----------------------------------------------\n');

for i = 1:max_iter
    x_new = g(x0);
    err = abs(x_new - x0);
    
    % Display row
    fprintf('%-5d %-12.6f %-12.6f %-12.6f\n', ...
        i, x0, x_new, err);
    
    if err < tol
        fprintf('Converged! Root is approximately: %.6f\n', x_new);
        return;
    end
    
    x0 = x_new;
end

disp('Max iterations reached. The method may be diverging.');