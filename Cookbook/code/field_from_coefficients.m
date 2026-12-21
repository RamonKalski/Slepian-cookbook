% field_from_coefficients.m
% Builds a field from spherical-harmonic coefficients in lmcosi format,
% plots it, and plots its power spectrum.
%
% Outputs:
%   lmcosi     coefficient table [degree order cosine-coef sine-coef]
%   data       field on a grid (same units as the coefficients)
%   lon, lat   grid [degrees]
%   sdl        power per degree (coefficient units squared)
%   el         degrees for sdl

% settings
L = 20;       % maximum degree
bta = -2;     % slope of the random power spectrum
res = 1;      % grid spacing [degrees]

% random coefficients with a power-law spectrum
lmcosi = plm2rnd(L, bta);

% one coefficient set by hand: the cosine part of degree 2, order 1
row = find(lmcosi(:,1)==2 & lmcosi(:,2)==1);
lmcosi(row, 3) = 3;

% coefficients to a grid
[data, lon, lat] = plm2xyz(lmcosi, res);

figure(1); clf
plotplm(data, lon*pi/180, lat*pi/180, 1);
kelicol(1); caxis([-1 1]*max(abs(data(:)))); colorbar
title(sprintf('Random field up to degree %d', L))

% power spectrum
[sdl, el] = plm2spec(lmcosi);
figure(2); clf
loglog(el(2:end), sdl(2:end), 'o-')
grid on; xlabel('Degree l'); ylabel('Power per degree')
title('Power spectrum')
