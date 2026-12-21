% harmonic_combination.m
% Adds three spherical harmonics with chosen weights and plots the sum.
%
% Outputs:
%   F          the combined function on the grid (unitless)
%   lon, lat   grid [degrees]

% settings
res = 0.5;               % grid spacing [degrees]
degs = [3 1 5];          % degrees of the three harmonics
ords = [1 -1 -2];        % orders of the three harmonics
wts = [4 -0.2 2];        % weight of each harmonic

lon = 0:res:360;
lat = 90:-res:-90;

% add up the weighted harmonics
F = zeros(numel(lat), numel(lon));
for k = 1:numel(degs)
  F = F + wts(k)*ylm(degs(k), ords(k), (90-lat)*pi/180, lon*pi/180);
end

figure(1); clf
plotplm(F, lon*pi/180, lat*pi/180, 1);
kelicol(1); caxis([-1 1]*max(abs(F(:)))); colorbar
title('4 Y_{3,1} - 0.2 Y_{1,-1} + 2 Y_{5,-2}')
