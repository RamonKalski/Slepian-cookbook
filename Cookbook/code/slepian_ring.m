% slepian_ring.m
% Computes Slepian functions for the ring (band) between two polar caps.
%
% Outputs:
%   G      Slepian coefficients, sorted, ADDMOUT order (unitless)
%   V      concentration values, sorted (0 to 1)

% settings
TH = [70 40];   % outer and inner cap radius of the ring [degrees]
L = 20;         % maximum degree
res = 0.5;      % plot grid spacing [degrees]

[G, V] = glmalpharing(TH, L);   % sorted best first by default

figure(1); clf
data = plm2xyz(coef2lmcosi(G(:,1), 1), res);
plotplm(data, [], [], 1, res);
kelicol(1); caxis([-1 1]*max(abs(data(:)))); colorbar
title(sprintf('Best function for the ring between %d and %d degrees', TH(2), TH(1)))
