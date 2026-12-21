% slepian_polar_cap.m
% Computes Slepian functions for a cap around the north pole, sorts them
% by concentration, and plots the best one.
%
% Outputs:
%   G      Slepian coefficients, sorted best first, ADDMOUT order (unitless)
%   V      concentration values, sorted (0 to 1)

% settings
TH = 40;     % cap radius [degrees]
L = 20;      % maximum degree
res = 0.5;   % plot grid spacing [degrees]

% for caps the output is not sorted, so sort it here
[G, V] = glmalpha(TH, L, 1, 0);
[V, order] = sort(V, 'descend');
G = G(:, order);

lmcosi = coef2lmcosi(G(:,1), 1);
data = plm2xyz(lmcosi, res);

figure(1); clf
% 5 = view from above the north pole; the last input sets the color range
cax = [-1 1]*max(abs(data(:)));
plotplm(data, [], [], 5, res, [], [], cax);
kelicol(1); caxis(cax); colorbar
title(sprintf('Best function for a %d degree polar cap, L = %d', TH, L))
