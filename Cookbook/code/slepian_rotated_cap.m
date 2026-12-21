% slepian_rotated_cap.m
% Computes Slepian functions for a cap centered anywhere on the sphere.
%
% Outputs:
%   G      coefficients of the first J functions, ADDMOUT order (unitless)
%   V      their concentration values (0 to 1)

% settings
TH = 20;        % cap radius [degrees]
L = 20;         % maximum degree
lon0 = 180;     % cap center longitude [degrees]
cola0 = 45;     % cap center colatitude [degrees]
omega = 0;      % spin of the cap about its own center [degrees]
J = 10;         % how many functions to compute
res = 0.5;      % plot grid spacing [degrees]

[G, V] = glmalphaptoJ(TH, L, lon0, cola0, omega, J);

figure(1); clf
data = plm2xyz(coef2lmcosi(G(:,1), 1), res);
plotplm(data, [], [], 1, res);
kelicol(1); caxis([-1 1]*max(abs(data(:)))); colorbar
title(sprintf('Best function, %d degree cap at lon %d, colat %d', TH, lon0, cola0))
