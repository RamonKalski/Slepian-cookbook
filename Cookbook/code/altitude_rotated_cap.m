% altitude_rotated_cap.m
% Computes altitude-cognizant Slepian functions for potential data in a
% cap centered away from the north pole.
%
% Outputs:
%   Grot      coefficients of the first J functions on the surface,
%             ADDMOUT order (unitless)
%   V         their concentration values (0 to 1)
%   coefalt   the best function continued up to the data radius

% settings
TH = 16;              % cap radius [degrees]
L = 20;               % maximum degree
rplanet = 6371;       % planet radius [km]
rsat = 6371 + 400;    % average data radius [km]
lon0 = 90;            % cap center longitude [degrees]
cola0 = 20;           % cap center colatitude [degrees]
omega = 0;            % spin about the cap center [degrees]
J = 50;               % how many functions to compute
res = 0.5;            % plot grid spacing [degrees]

[Grot, V] = glmalphapotuptoJp(TH, L, rsat, rplanet, lon0, cola0, omega, J);
coefalt = potup(Grot(:,1), rsat, rplanet, L, 0);

data = plm2xyz(coef2lmcosi(coefalt, 1), res);
figure(1); clf
% view from above the north pole; the last input sets the color range
cax = [-1 1]*max(abs(data(:)));
plotplm(data, [], [], 5, res, [], [], cax);
kelicol(1); caxis(cax); colorbar
title(sprintf('Best function at %d km, %d degree cap at lon %d, colat %d', ...
      rsat - rplanet, TH, lon0, cola0))
