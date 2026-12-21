% slepian_eigenvalues.m
% Plots the concentration values of the Slepian functions for a region
% and marks the Shannon number, a guide for how many functions to keep.
%
% Outputs:
%   V      concentration values, sorted (0 to 1)
%   N      Shannon number

% settings
dom = 'africa';   % named region
L = 20;           % maximum degree

[G, V, EL, EM, N] = glmalpha(dom, L, [], 0);

figure(1); clf
plot(1:numel(V), V, 'o', 'markersize', 3); hold on
plot([N N], [0 1], 'r-', 'linewidth', 1.5)
xlim([0 3*N]); ylim([-0.05 1.05]); grid on
xlabel('Function number (best first)'); ylabel('Concentration value')
legend('concentration', sprintf('Shannon number N = %.1f', N), 'location', 'northeast')
title(sprintf('%s, L = %d', dom, L))
