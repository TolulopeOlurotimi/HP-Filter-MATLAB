% =========================================================
% HODRICK-PRESCOTT FILTER: DEMONSTRATION
% =========================================================
% This example demonstrates how to decompose a quarterly
% economic time series into trend and cyclical components
% using the hp_filter function.
%
% Requirements:
%   hp_filter.m
%   Base MATLAB (no additional toolbox required)
% =========================================================

clear;
clc;
close all;

%% 1. Generate an illustrative quarterly time series

% Set random seed for reproducibility
rng(42);

% Number of quarterly observations
T = 160;

% Time index
t = (1:T)';

% Long-run economic growth
true_trend = 100 + 0.5*t;

% Business cycle fluctuations
true_cycle = 4*sin(2*pi*t/20);

% Random economic disturbances
noise = 0.8*randn(T,1);

% Construct simulated economic output
y = true_trend + true_cycle + noise;


%% 2. Apply the Hodrick-Prescott filter

% Standard smoothing parameter for quarterly data
lambda = 1600;

% Estimate trend and cyclical components
[trend, cycle] = hp_filter(y, lambda);


%% 3. Plot the original series and estimated trend

figure('Color','w','Position',[100 100 1000 700]);

subplot(2,1,1);

plot(t, y, 'b-', 'LineWidth', 1.2);
hold on;

plot(t, trend, 'r-', 'LineWidth', 2);

xlabel('Quarter');
ylabel('Economic Output');

title('Original Time Series and Estimated HP Trend');

legend('Original Series', 'HP Trend', ...
    'Location', 'northwest');

grid on;


%% 4. Plot the cyclical component

subplot(2,1,2);

plot(t, cycle, 'Color', [0.35 0.15 0.65], ...
    'LineWidth', 1.5);

hold on;

yline(0, 'k--');

xlabel('Quarter');
ylabel('Deviation from Trend');

title('Cyclical Component of Economic Output');

grid on;


%% 5. Verify the decomposition

reconstruction_error = max(abs(y - (trend + cycle)));

fprintf('HP Filter Demonstration Completed.\n');
fprintf('Number of observations: %d\n', T);
fprintf('Smoothing parameter: %d\n', lambda);
fprintf('Maximum reconstruction error: %.10e\n', ...
    reconstruction_error);


%% 6. Export the demonstration figure

exportgraphics(gcf, 'hp_filter_demo.png', ...
    'Resolution', 300);