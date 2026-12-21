% slepian_custom_region.m
% Computes Slepian functions for a region you outline yourself.
%
% Outputs:
%   XY     closed outline [lon lat] in degrees
%   G      Slepian coefficients, ADDMOUT order (unitless)
%   V      concentration values, sorted (0 to 1)

% settings
L = 20;      % maximum degree
res = 0.5;   % plot grid spacing [degrees]

% outline: a lon/lat box, listed clockwise and closed (last = first)
lonb = [280 320 320 280 280];
latb = [ 50  50  20  20  50];
XY = [lonb(:) latb(:)];

[G, V] = glmalpha(XY, L);

figure(1); clf
data = plm2xyz(coef2lmcosi(G(:,1), 1), res);
plotplm(data, [], [], 4, res); hold on
plot(XY(:,1), XY(:,2), 'k-', 'linewidth', 1.5)
kelicol(1); caxis([-1 1]*max(abs(data(:)))); colorbar
title(sprintf('Best function for a custom box, concentration %.3f', V(1)))
