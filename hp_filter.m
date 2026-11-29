function [trend, cycle] = hp_filter(y, lambda)

% =========================================================
% HODRICK-PRESCOTT FILTER
% =========================================================
% Description:
% Decomposes a time series into its long-run trend and
% cyclical components using penalized least squares.
%
% Syntax:
%   [trend, cycle] = hp_filter(y, lambda)
%
% Inputs:
%   y      - Numeric time-series vector
%   lambda - Smoothing parameter
%
% Common smoothing parameters:
%   Annual data    : 6.25
%   Quarterly data : 1600
%   Monthly data   : 129600
%
% Outputs:
%   trend - Estimated long-run trend
%   cycle - Deviations from the estimated trend
%
% Requirements:
%   Base MATLAB (no additional toolbox required)
% =========================================================

    % Validate input data
    validateattributes(y, {'numeric'}, ...
        {'vector', 'real', 'finite', 'nonempty'});

    validateattributes(lambda, {'numeric'}, ...
        {'scalar', 'real', 'finite', 'nonnegative'});

    % Preserve original vector orientation
    row_input = isrow(y);

    % Convert input to a column vector
    y = double(y(:));

    % Number of observations
    T = length(y);

    if T < 3
        error('The time series must contain at least three observations.');
    end

    % Construct the second-difference matrix
    D = diff(speye(T), 2, 1);

    % Construct the penalized least-squares system
    A = speye(T) + lambda * (D' * D);

    % Estimate the trend component
    trend = A \ y;

    % Calculate the cyclical component
    cycle = y - trend;

    % Restore original vector orientation
    if row_input
        trend = trend.';
        cycle = cycle.';
    end

end