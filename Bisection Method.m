clc; clear; close all;

% --- User Inputs ---
f = @(x) x^3 - x - 2; % Example function
a = 1;                % Lower bound
b = 2;                % Upper bound
tol = 1e-5;           % Tolerance
max_iter = 20;        % Max iterations

% --- Check if root is bracketed ---
if f(a) * f(b) >= 0
    error('Root is not bracketed in the interval [%f, %f]. Change a or b.', a, b);
end

% --- Bisection Algorithm ---
fprintf('%-8s %-12s %-9s %-15s %-10s %-5s\n', ...
    'n', 'a', 'b', 'c = mid', 'f(c)', 'Error');
fprintf('------------------------------------------------------------------------\n');

for i = 1:max_iter
    c = (a + b) / 2;
    err = abs(b - a);
    
    % Display row in table
    fprintf('%-5d %-12.6f %-12.6f %-12.6f %-12.6f %-12.6f\n', ...
        i, a, b, c, f(c), err);
    
    % Check for convergence
    if abs(f(c)) < 1e-10 || err < tol
        fprintf('Converged! Root is approximately: %.6f', c);
        return;
    end
    
    % Update Interval
    if f(a) * f(c) < 0
        b = c;
    else
        a = c;
    end
end

disp('Max iterations reached without full convergence.');